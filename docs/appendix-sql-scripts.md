# Apêndice — Scripts SQL

Este apêndice registra scripts, migrations e reparos. Não excluir arquivos executados: eles compõem a rastreabilidade técnica.

## Migrações versionadas e conferência de produção

Em 06/12/2026, o [Supabase original](https://supabase.com/dashboard/project/mmuzdakjliottmsxfhbd) registrava sete versões alinhadas com o Git. O quadro registra a conferência do histórico de migrações. A validação do schema e das permissões segue no [contrato operacional](consolidacao/CONTRATO_OPERACIONAL.md).

| Versão | Finalidade | Histórico remoto |
|---|---|---|
| [`202607120001`](../supabase/migrations/202607120001_add_visual_variant_settings_and_titles.sql) | Variantes visuais e títulos do navegador e Apple Touch. | Registrada |
| [`202607120002`](../supabase/migrations/202607120002_add_password_reset_rate_limits.sql) | Limites de recuperação de senha. | Registrada |
| [`202607130001`](../supabase/migrations/202607130001_add_managed_pages.sql) | Páginas gerenciadas, RLS e conteúdo inicial. | Registrada |
| [`202607130002`](../supabase/migrations/202607130002_make_usage_guide_public.sql) | Publicação do Guia de Utilização na rota canônica. | Registrada |
| [`202607130003`](../supabase/migrations/202607130003_update_terms_and_privacy_content.sql) | Atualização dos Termos e da Política de Privacidade. | Registrada |
| [`202607140001`](../supabase/migrations/202607140001_add_user_pre_registrations.sql) | Pré-cadastros administrativos. | Registrada |
| [`202607140002`](../supabase/migrations/202607140002_expand_visual_template_tokens.sql) | Expansão dos tokens dos templates. | Registrada |
| [`202607250001`](../supabase/migrations/202607250001_expand_independent_visual_tokens.sql) | Expansão aditiva das cores independentes, preservando `visual_variant_settings`. | Pendente no ledger de produção; original destrutivo arquivado; não executar sem autorização. |

O [guia de retomada](consolidacao/GUIA_CANONICO.md#cópias-preservadas) identifica o CSV dos seis templates. Para avaliar uma atualização futura, compare a configuração atual com o candidato e valide o utilitário aditivo `scripts/visual-reconcile.mjs` offline antes de propor uma alteração no banco.

## Repair

### `supabase/repairs/repair_managed_pages_utf8.sql`

- corrige Termos e Guia;
- ASCII-only;
- escapes Unicode;
- sem BOM;
- idempotente;
- preserva IDs, rotas e publicação.

## Scripts históricos de bootstrap

Utilizar somente mediante revisão e autorização, em ambiente novo e isolado. Não reaplicar ao banco original recuperado.

- `docs/supabase-base-schema.sql`
- `docs/supabase-storage-business-card-assets.sql`
- `docs/supabase-governance-users-audit-import.sql`
- `docs/supabase-visual-variants-and-icons.sql`

Scripts complementares legados devem permanecer por compatibilidade e rastreabilidade.

## Ordem conceitual

1. schema base;
2. Storage;
3. governança, roles e auditoria;
4. variantes e assets;
5. migrations posteriores;
6. primeiro admin;
7. validação de policies.

`managed_pages` depende de `public.is_admin()` para as policies administrativas.

## Histórico da CLI

Referência histórica de comandos da CLI. Qualquer reparo exige reconciliação prévia entre schema, migrations e histórico efetivo, além de autorização específica. Não executar automaticamente:

```powershell
npx.cmd supabase migration repair <versao> --status applied
npx.cmd supabase migration list
npx.cmd supabase db push --dry-run
```

Não executar `db push` normal depois de aplicar o mesmo SQL manualmente.

## Verificações

### Tabelas

```sql
select
  to_regclass('public.business_cards') as business_cards,
  to_regclass('public.user_profiles') as user_profiles,
  to_regclass('public.card_scan_events') as card_scan_events,
  to_regclass('public.brand_settings') as brand_settings,
  to_regclass('public.audit_logs') as audit_logs,
  to_regclass('public.managed_pages') as managed_pages;
```

### Policies

```sql
select tablename, policyname, cmd, roles, qual, with_check
from pg_policies
where schemaname = 'public'
order by tablename, policyname;
```

### Mojibake

```sql
select page_key
from public.managed_pages
where
  strpos(title, U&'\00C3') > 0
  or strpos(coalesce(subtitle, ''), U&'\00C3') > 0
  or strpos(coalesce(version_label, ''), U&'\00C3') > 0
  or strpos(content::text, U&'\00C3') > 0
  or strpos(content::text, U&'\00C2') > 0
  or strpos(content::text, U&'\FFFD') > 0;
```

Resultado esperado: zero linhas.

## Cuidados

- revisar SQL antes de executar;
- não usar scripts destrutivos sem backup;
- manter idempotência;
- revalidar RLS;
- sincronizar `database.types.ts`;
- não alterar production automaticamente.

## Revisão focal de 10/12/2026 — tokens visuais

O Supabase original `mmuzdakjliottmsxfhbd` está `ACTIVE_HEALTHY`, sa-east-1, PostgreSQL 17. Ledger de produção: sete versões; `202607250001` não registrada. Não há branches Supabase de desenvolvimento listadas. O arquivo estava versionado no Git, não apenas no Windows; a expressão histórica 'exclusivamente local' significava não aplicado no ledger remoto. Não foi possível verificar instâncias locais/externas não conectadas; antes de usar esta versão em outro ambiente, conferir seu histórico e não reparar/reaplicar uma migration já registrada.

Consulta somente leitura: um singleton, seis objetos com 45 tokens cada (270/270), zero chaves ausentes ou extras; 12 valores divergem do padrão histórico (dark_black 8, light_image_3 2, light_image_4 2). O SQL antigo sobrescrevia integralmente o JSON e o timestamp. Simulação de merge aditivo retornou o JSON original. Não há necessidade de executar a migration no banco atual. A versão corrigida da migration pendente preserva valores e chaves extras, completa apenas ausências, rejeita estrutura/tipos inválidos ou singleton ausente, usa lock da linha e evita UPDATE quando não há mudanças. Não cria funções persistentes nem muda RLS/grants. Original preservado byte a byte em `docs/archive/202607250001_expand_independent_visual_tokens.sql.original`, blob `1b16386a5ce85ae890f4202698212f96b6dca14e`; não executar arquivo histórico. Testes SQL em PostgreSQL 17 descartável via `bash scripts/test-visual-migration.sh` (Docker, sem portas ou credenciais reais) e testes JS offline `node scripts/visual-reconcile.test.mjs`. A aplicação/registro no ledger remoto não está autorizada por esta revisão; não usar migration repair para simular aplicação. Produção Vercel preservada. [Evidência na issue #7](https://github.com/tuliust/cartaovisitas/issues/7#issuecomment-7604942499).

## Encerramento focal — 10/12/2026 (BRT)

Supabase original `mmuzdakjliottmsxfhbd` ativo; 7 versões registradas de 8 arquivos. Comparativo pós-merge somente leitura: 270/270 tokens presentes, zero ausentes, 12 valores diferentes dos defaults preservados; merge aditivo sem diferenças. `202607250001` corrigida no Git, não aplicada ao banco; não executar `db push`, replay do original ou `migration repair` por conveniência. Não há necessidade de escrita para completar tokens. [CI 48679632627](https://github.com/tuliust/cartaovisitas/actions/runs/48679632627): 9/9 testes JS e 9/9 cenários PostgreSQL 17 descartável, além da comparação de defaults e integridade do original. Original preservado fora da pasta executável em `docs/archive/202607250001_expand_independent_visual_tokens.sql.original`, blob `1b16386a5ce85ae890f4202698212f96b6dca14e`. Antes de utilizar em outros ambientes, conferir seu ledger; não reescrever versões já aplicadas nem executar o original.
