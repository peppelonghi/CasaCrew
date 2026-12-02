-- Casa Crew — un solo Studio, due punti di partenza.
--
-- kind = 'property': grafica di un immobile (le colonne Studio già presenti).
-- kind = 'topic':    post su un argomento (ex "Contenuti social"): argomento,
--                    titolo (title), testo breve (body), foto (cover_image_url).
-- Template, firma, formato e didascalia restano in comune.
-- Le bozze esistenti diventano tutte 'property'.

alter table public.social_drafts
  add column kind text not null default 'property'
    check (kind in ('property', 'topic')),
  add column topic text
    check (topic in ('curiosita', 'consigli_vendita', 'consigli_acquisto')),
  add column body text
    check (char_length(body) <= 240),
  add constraint social_drafts_topic_required
    check (kind <> 'topic' or topic is not null);

grant update (kind, topic, body) on public.social_drafts to authenticated;
