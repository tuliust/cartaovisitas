-- 202607250001 was not registered in the production ledger on 2026-12-10.
-- Original destructive version preserved verbatim under docs/archive (blob
-- 1b16386a5ce85ae890f4202698212f96b6dca14e). Do not replay it.
-- Add missing variants/tokens only. Existing values and unknown keys win.
-- Reject malformed existing data without silently replacing it.
-- No UPDATE (including updated_at) when the JSON is already complete.
DO $reconcile$
DECLARE
  defaults constant jsonb := $template_tokens$
{
  "dark_black": {
    "primary_color": "#ffffff",
    "secondary_color": "#fdb642",
    "background_color": "#000000",
    "surface_color": "#000000",
    "text_color": "#ffffff",
    "background_overlay_opacity": 0,
    "card_surface_opacity": 0.78,
    "background_opacity": 0,
    "surface_opacity": 0.78,
    "overlay_color": "#000000",
    "raised_surface_color": "#000000",
    "raised_surface_opacity": 0.94,
    "header_color": "#000000",
    "header_opacity": 0.88,
    "text_opacity": 1,
    "muted_text_color": "#ffffff",
    "muted_text_opacity": 0.72,
    "subtle_text_color": "#ffffff",
    "subtle_text_opacity": 0.56,
    "border_color": "#ffffff",
    "border_opacity": 0.14,
    "icon_color": "#ffffff",
    "icon_opacity": 1,
    "input_background_color": "#000000",
    "input_background_opacity": 0.76,
    "input_text_color": "#ffffff",
    "input_text_opacity": 1,
    "input_placeholder_color": "#ffffff",
    "input_placeholder_opacity": 0.48,
    "primary_button_color": "#fdb642",
    "primary_button_opacity": 1,
    "primary_button_text_color": "#000000",
    "primary_button_text_opacity": 1,
    "secondary_button_color": "#808080",
    "secondary_button_opacity": 0.18,
    "secondary_button_text_color": "#ffffff",
    "secondary_button_text_opacity": 1,
    "auxiliary_button_color": "#000000",
    "auxiliary_button_opacity": 1,
    "auxiliary_button_text_color": "#ffffff",
    "auxiliary_button_text_opacity": 1,
    "focus_color": "#fdb642",
    "focus_opacity": 1,
    "modal_backdrop_color": "#000000",
    "modal_backdrop_opacity": 0.72
  },
  "dark_image_1": {
    "primary_color": "#ffffff",
    "secondary_color": "#ee286e",
    "background_color": "#000000",
    "surface_color": "#000000",
    "text_color": "#ffffff",
    "background_overlay_opacity": 0.72,
    "card_surface_opacity": 0.78,
    "background_opacity": 0.72,
    "surface_opacity": 0.78,
    "overlay_color": "#000000",
    "raised_surface_color": "#000000",
    "raised_surface_opacity": 0.94,
    "header_color": "#000000",
    "header_opacity": 0.88,
    "text_opacity": 1,
    "muted_text_color": "#ffffff",
    "muted_text_opacity": 0.72,
    "subtle_text_color": "#ffffff",
    "subtle_text_opacity": 0.56,
    "border_color": "#ffffff",
    "border_opacity": 0.14,
    "icon_color": "#ffffff",
    "icon_opacity": 1,
    "input_background_color": "#000000",
    "input_background_opacity": 0.76,
    "input_text_color": "#ffffff",
    "input_text_opacity": 1,
    "input_placeholder_color": "#ffffff",
    "input_placeholder_opacity": 0.48,
    "primary_button_color": "#ee286e",
    "primary_button_opacity": 1,
    "primary_button_text_color": "#ffffff",
    "primary_button_text_opacity": 1,
    "secondary_button_color": "#808080",
    "secondary_button_opacity": 0.18,
    "secondary_button_text_color": "#ffffff",
    "secondary_button_text_opacity": 1,
    "auxiliary_button_color": "#000000",
    "auxiliary_button_opacity": 1,
    "auxiliary_button_text_color": "#ffffff",
    "auxiliary_button_text_opacity": 1,
    "focus_color": "#ee286e",
    "focus_opacity": 1,
    "modal_backdrop_color": "#000000",
    "modal_backdrop_opacity": 0.72
  },
  "dark_image_2": {
    "primary_color": "#ffffff",
    "secondary_color": "#00ac7c",
    "background_color": "#000000",
    "surface_color": "#000000",
    "text_color": "#ffffff",
    "background_overlay_opacity": 0.72,
    "card_surface_opacity": 0.78,
    "background_opacity": 0.72,
    "surface_opacity": 0.78,
    "overlay_color": "#000000",
    "raised_surface_color": "#000000",
    "raised_surface_opacity": 0.94,
    "header_color": "#000000",
    "header_opacity": 0.88,
    "text_opacity": 1,
    "muted_text_color": "#ffffff",
    "muted_text_opacity": 0.72,
    "subtle_text_color": "#ffffff",
    "subtle_text_opacity": 0.56,
    "border_color": "#ffffff",
    "border_opacity": 0.14,
    "icon_color": "#ffffff",
    "icon_opacity": 1,
    "input_background_color": "#000000",
    "input_background_opacity": 0.76,
    "input_text_color": "#ffffff",
    "input_text_opacity": 1,
    "input_placeholder_color": "#ffffff",
    "input_placeholder_opacity": 0.48,
    "primary_button_color": "#00ac7c",
    "primary_button_opacity": 1,
    "primary_button_text_color": "#ffffff",
    "primary_button_text_opacity": 1,
    "secondary_button_color": "#808080",
    "secondary_button_opacity": 0.18,
    "secondary_button_text_color": "#ffffff",
    "secondary_button_text_opacity": 1,
    "auxiliary_button_color": "#000000",
    "auxiliary_button_opacity": 1,
    "auxiliary_button_text_color": "#ffffff",
    "auxiliary_button_text_opacity": 1,
    "focus_color": "#00ac7c",
    "focus_opacity": 1,
    "modal_backdrop_color": "#000000",
    "modal_backdrop_opacity": 0.72
  },
  "light_white": {
    "primary_color": "#000000",
    "secondary_color": "#00ac7c",
    "background_color": "#ffffff",
    "surface_color": "#ffffff",
    "text_color": "#000000",
    "background_overlay_opacity": 0,
    "card_surface_opacity": 0.82,
    "background_opacity": 0,
    "surface_opacity": 0.82,
    "overlay_color": "#ffffff",
    "raised_surface_color": "#ffffff",
    "raised_surface_opacity": 0.94,
    "header_color": "#ffffff",
    "header_opacity": 0.88,
    "text_opacity": 1,
    "muted_text_color": "#000000",
    "muted_text_opacity": 0.72,
    "subtle_text_color": "#000000",
    "subtle_text_opacity": 0.56,
    "border_color": "#000000",
    "border_opacity": 0.14,
    "icon_color": "#000000",
    "icon_opacity": 1,
    "input_background_color": "#ffffff",
    "input_background_opacity": 0.76,
    "input_text_color": "#000000",
    "input_text_opacity": 1,
    "input_placeholder_color": "#000000",
    "input_placeholder_opacity": 0.48,
    "primary_button_color": "#00ac7c",
    "primary_button_opacity": 1,
    "primary_button_text_color": "#ffffff",
    "primary_button_text_opacity": 1,
    "secondary_button_color": "#808080",
    "secondary_button_opacity": 0.18,
    "secondary_button_text_color": "#000000",
    "secondary_button_text_opacity": 1,
    "auxiliary_button_color": "#ffffff",
    "auxiliary_button_opacity": 1,
    "auxiliary_button_text_color": "#000000",
    "auxiliary_button_text_opacity": 1,
    "focus_color": "#00ac7c",
    "focus_opacity": 1,
    "modal_backdrop_color": "#000000",
    "modal_backdrop_opacity": 0.42
  },
  "light_image_3": {
    "primary_color": "#000000",
    "secondary_color": "#808080",
    "background_color": "#ffffff",
    "surface_color": "#ffffff",
    "text_color": "#000000",
    "background_overlay_opacity": 0.75,
    "card_surface_opacity": 0.82,
    "background_opacity": 0.75,
    "surface_opacity": 0.82,
    "overlay_color": "#ffffff",
    "raised_surface_color": "#ffffff",
    "raised_surface_opacity": 0.94,
    "header_color": "#ffffff",
    "header_opacity": 0.88,
    "text_opacity": 1,
    "muted_text_color": "#000000",
    "muted_text_opacity": 0.72,
    "subtle_text_color": "#000000",
    "subtle_text_opacity": 0.56,
    "border_color": "#000000",
    "border_opacity": 0.14,
    "icon_color": "#000000",
    "icon_opacity": 1,
    "input_background_color": "#ffffff",
    "input_background_opacity": 0.76,
    "input_text_color": "#000000",
    "input_text_opacity": 1,
    "input_placeholder_color": "#000000",
    "input_placeholder_opacity": 0.48,
    "primary_button_color": "#808080",
    "primary_button_opacity": 1,
    "primary_button_text_color": "#ffffff",
    "primary_button_text_opacity": 1,
    "secondary_button_color": "#808080",
    "secondary_button_opacity": 0.18,
    "secondary_button_text_color": "#000000",
    "secondary_button_text_opacity": 1,
    "auxiliary_button_color": "#ffffff",
    "auxiliary_button_opacity": 1,
    "auxiliary_button_text_color": "#000000",
    "auxiliary_button_text_opacity": 1,
    "focus_color": "#808080",
    "focus_opacity": 1,
    "modal_backdrop_color": "#000000",
    "modal_backdrop_opacity": 0.42
  },
  "light_image_4": {
    "primary_color": "#000000",
    "secondary_color": "#fdb642",
    "background_color": "#ffffff",
    "surface_color": "#ffffff",
    "text_color": "#000000",
    "background_overlay_opacity": 0.75,
    "card_surface_opacity": 0.82,
    "background_opacity": 0.75,
    "surface_opacity": 0.82,
    "overlay_color": "#ffffff",
    "raised_surface_color": "#ffffff",
    "raised_surface_opacity": 0.94,
    "header_color": "#ffffff",
    "header_opacity": 0.88,
    "text_opacity": 1,
    "muted_text_color": "#000000",
    "muted_text_opacity": 0.72,
    "subtle_text_color": "#000000",
    "subtle_text_opacity": 0.56,
    "border_color": "#000000",
    "border_opacity": 0.14,
    "icon_color": "#000000",
    "icon_opacity": 1,
    "input_background_color": "#ffffff",
    "input_background_opacity": 0.76,
    "input_text_color": "#000000",
    "input_text_opacity": 1,
    "input_placeholder_color": "#000000",
    "input_placeholder_opacity": 0.48,
    "primary_button_color": "#fdb642",
    "primary_button_opacity": 1,
    "primary_button_text_color": "#000000",
    "primary_button_text_opacity": 1,
    "secondary_button_color": "#808080",
    "secondary_button_opacity": 0.18,
    "secondary_button_text_color": "#000000",
    "secondary_button_text_opacity": 1,
    "auxiliary_button_color": "#ffffff",
    "auxiliary_button_opacity": 1,
    "auxiliary_button_text_color": "#000000",
    "auxiliary_button_text_opacity": 1,
    "focus_color": "#fdb642",
    "focus_opacity": 1,
    "modal_backdrop_color": "#000000",
    "modal_backdrop_opacity": 0.42
  }
}
$template_tokens$::jsonb;
  current_settings jsonb;
  next_settings jsonb;
  variant record;
  token record;
  actual_variant jsonb;
BEGIN
  -- Production has UNIQUE(singleton), CHECK(singleton). Lock the one row
  -- before reading to avoid replacing concurrent edits with stale JSON.
  SELECT visual_variant_settings INTO STRICT current_settings
    FROM public.brand_settings WHERE singleton = true FOR UPDATE;

  IF jsonb_typeof(current_settings) IS DISTINCT FROM 'object' THEN
    RAISE EXCEPTION 'visual reconciliation blocked: invalid root';
  END IF;

  next_settings := current_settings;
  FOR variant IN SELECT key, value FROM jsonb_each(defaults) LOOP
    IF NOT (current_settings ? variant.key) THEN
      next_settings := next_settings || jsonb_build_object(variant.key, variant.value);
      CONTINUE;
    END IF;

    actual_variant := current_settings -> variant.key;
    IF jsonb_typeof(actual_variant) IS DISTINCT FROM 'object' THEN
      RAISE EXCEPTION 'visual reconciliation blocked: invalid variant %', variant.key;
    END IF;
    FOR token IN SELECT key, value FROM jsonb_each(variant.value) LOOP
      IF (actual_variant ? token.key) AND
         jsonb_typeof(actual_variant -> token.key) IS DISTINCT FROM jsonb_typeof(token.value) THEN
        RAISE EXCEPTION 'visual reconciliation blocked: invalid token %.%', variant.key, token.key;
      END IF;
    END LOOP;
    -- Right-hand object wins only at the token level, preserving every
    -- existing value, including zero, empty string and extra keys.
    next_settings := next_settings || jsonb_build_object(
      variant.key, variant.value || actual_variant
    );
  END LOOP;

  IF next_settings IS DISTINCT FROM current_settings THEN
    UPDATE public.brand_settings
      SET visual_variant_settings = next_settings, updated_at = now()
      WHERE singleton = true;
  END IF;
END;
$reconcile$;
