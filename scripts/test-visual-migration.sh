#!/usr/bin/env bash
set -euo pipefail
# Only a disposable PostgreSQL container; no ports, remote URLs or secrets.
cd "$(dirname "$0")/.."
migration='supabase/migrations/202607250001_expand_independent_visual_tokens.sql'
archive='docs/archive/202607250001_expand_independent_visual_tokens.sql.original'
test "$(git hash-object "$archive")" = "1b16386a5ce85ae890f4202698212f96b6dca14e"
node --input-type=module <<'JS'
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {v} from './scripts/visual-reconcile.mjs';
const read = p => JSON.parse(readFileSync(p,'utf8').match(/\$template_tokens\$([\s\S]*?)\$template_tokens\$::jsonb/)[1]);
assert.deepEqual(read('docs/archive/202607250001_expand_independent_visual_tokens.sql.original'),v);
assert.deepEqual(read('supabase/migrations/202607250001_expand_independent_visual_tokens.sql'),v);
assert.equal(Object.keys(v).length,6);
assert.equal(Object.values(v).reduce((n,x)=>n+Object.keys(x).length,0),270);
console.log('PASS: original blob and SQL/JS defaults agree (270 tokens)');
JS
name="car-visual-lab-${GITHUB_RUN_ID:-$$}-${GITHUB_RUN_ATTEMPT:-1}"
docker run --rm -d --network none --name "$name" -e POSTGRES_PASSWORD=fixture-only -e POSTGRES_DB=visual_lab postgres:17 >/dev/null
trap 'docker stop "$name" >/dev/null 2>&1 || true' EXIT
for attempt in $(seq 1 45); do
  if docker exec "$name" pg_isready -U postgres -d visual_lab >/dev/null 2>&1; then break; fi
  sleep 1
done
psql_lab() { docker exec -i "$name" psql -X -v ON_ERROR_STOP=1 -U postgres -d visual_lab "$@"; }
psql_lab <<'SQL'
CREATE TABLE public.brand_settings(
  id integer PRIMARY KEY, singleton boolean NOT NULL,
  visual_variant_settings jsonb, updated_at timestamptz NOT NULL,
  other_setting text NOT NULL
);
CREATE TABLE public.update_audit(n integer NOT NULL);
INSERT INTO public.update_audit VALUES (0);
CREATE FUNCTION public.record_fixture_update() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN UPDATE public.update_audit SET n=n+1; RETURN NEW; END; $$;
CREATE TRIGGER fixture_update AFTER UPDATE ON public.brand_settings
  FOR EACH ROW EXECUTE FUNCTION public.record_fixture_update();
INSERT INTO public.brand_settings VALUES
  (1,true,'{}','2000-01-01Z','unchanged'),
  (2,false,'{"unrelated":true}','2000-01-01Z','other-row');
SQL
psql_lab < "$migration"
psql_lab <<'SQL'
DO $$ DECLARE v jsonb; BEGIN
  SELECT visual_variant_settings INTO STRICT v FROM public.brand_settings WHERE id=1;
  IF (SELECT count(*) FROM jsonb_object_keys(v)) <> 6 OR
    EXISTS (SELECT 1 FROM jsonb_each(v) e WHERE (SELECT count(*) FROM jsonb_object_keys(e.value)) <> 45)
    THEN RAISE EXCEPTION 'missing defaults'; END IF;
  IF (SELECT n FROM public.update_audit) <> 1 THEN RAISE EXCEPTION 'expected one update'; END IF;
  RAISE NOTICE 'PASS: empty object receives all 270 defaults';
END $$;
CREATE TABLE public.expected_fixture AS SELECT visual_variant_settings AS v FROM public.brand_settings WHERE id=1;
-- Modify only synthetic data: preserve customized values including zero, empty,
-- extra nested token and an unknown variant. Remove a token and a whole variant.
UPDATE public.expected_fixture SET v = jsonb_set(jsonb_set(v,'{dark_black,primary_color}','""'),'{dark_black,header_opacity}','0')
  || '{"custom_variant":{"keep":true}}';
UPDATE public.expected_fixture SET v = jsonb_set(v,'{dark_black,custom_token}','{"nested":[1,2]}');
UPDATE public.brand_settings SET visual_variant_settings =
  (SELECT (v #- '{dark_black,secondary_color}') - 'light_white' FROM public.expected_fixture),
  updated_at='2000-01-01Z' WHERE id=1;
UPDATE public.update_audit SET n=0;
SQL
psql_lab < "$migration"
psql_lab <<'SQL'
DO $$ BEGIN
  IF (SELECT visual_variant_settings FROM public.brand_settings WHERE id=1)
     IS DISTINCT FROM (SELECT v FROM public.expected_fixture) THEN RAISE EXCEPTION 'custom value lost or missing key not filled'; END IF;
  IF (SELECT n FROM public.update_audit) <> 1 THEN RAISE EXCEPTION 'unexpected update count'; END IF;
  IF NOT EXISTS(SELECT 1 FROM public.brand_settings WHERE id=1 AND other_setting='unchanged' AND updated_at>'2000-01-01Z') THEN RAISE EXCEPTION 'unrelated setting or timestamp'; END IF;
  IF NOT EXISTS(SELECT 1 FROM public.brand_settings WHERE id=2 AND visual_variant_settings='{"unrelated":true}' AND updated_at='2000-01-01Z' AND other_setting='other-row') THEN RAISE EXCEPTION 'unrelated row modified'; END IF;
  RAISE NOTICE 'PASS: missing token and variant filled; custom values, extras, unrelated settings and row preserved';
END $$;
CREATE TABLE public.saved_row AS SELECT * FROM public.brand_settings WHERE id=1;
UPDATE public.update_audit SET n=0;
SQL
psql_lab < "$migration"
psql_lab <<'SQL'
DO $$ BEGIN
  IF (SELECT n FROM public.update_audit) <> 0 OR EXISTS (SELECT * FROM public.brand_settings WHERE id=1 EXCEPT SELECT * FROM public.saved_row) THEN RAISE EXCEPTION 'not idempotent'; END IF;
  RAISE NOTICE 'PASS: repeat is no-op including updated_at and trigger count';
END $$;
SQL
# Reject malformed root, known variant and token, without partial writes.
for fixture in 'NULL' "'[]'::jsonb" "'{\"dark_black\":null}'::jsonb" "'{\"dark_black\":{\"header_opacity\":null}}'::jsonb" "'{\"dark_black\":{\"header_opacity\":\"bad\"}}'::jsonb"; do
  psql_lab -c "UPDATE public.brand_settings SET visual_variant_settings=$fixture, updated_at='2000-01-01Z' WHERE id=1; UPDATE public.update_audit SET n=0;" >/dev/null
  if output=$(psql_lab < "$migration" 2>&1); then echo 'FAIL: invalid fixture accepted'; exit 1; fi
  grep -q 'visual reconciliation blocked: invalid' <<< "$output"
  test "$(psql_lab -Atc "SELECT (visual_variant_settings IS NOT DISTINCT FROM $fixture AND updated_at='2000-01-01Z' AND (SELECT n FROM public.update_audit)=0) FROM public.brand_settings WHERE id=1")" = t
  echo 'PASS: malformed fixture rejected with no write'
done
psql_lab -c 'DELETE FROM public.brand_settings WHERE singleton=true; UPDATE public.update_audit SET n=0;' >/dev/null
if output=$(psql_lab < "$migration" 2>&1); then echo 'FAIL: missing singleton accepted'; exit 1; fi
grep -q 'query returned no rows' <<< "$output"
test "$(psql_lab -Atc 'SELECT count(*) FROM public.brand_settings WHERE singleton=true')" = 0
echo 'PASS: missing singleton rejected'
echo 'PASS: isolated PostgreSQL 17 migration suite'
