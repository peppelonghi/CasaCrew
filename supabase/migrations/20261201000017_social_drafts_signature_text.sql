-- Casa Crew — firma dei post su un argomento (Contenuti social).
--
-- Come la vecchia app (`editorial.signature`): un testo libero di al massimo
-- 4 righe e 220 caratteri. Le grafiche di un immobile continuano a usare
-- brand_name / brand_role / brand_contact.

alter table public.social_drafts
  add column signature_text text
    check (char_length(signature_text) <= 220);

grant update (signature_text) on public.social_drafts to authenticated;
