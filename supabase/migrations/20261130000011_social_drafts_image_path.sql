-- Casa Crew — grafica delle bozze social direttamente nello Storage.
--
-- Il file sta in media/<org>/personal/<user>/social_drafts/<id bozza>.jpg
-- (o .png): niente riga in assets. Il nome è l'id della bozza, quindi un
-- secondo caricamento sovrascrive lo stesso file invece di crearne un altro.
-- image_asset_id resta per le righe vecchie ma l'app non lo usa più.

alter table public.social_drafts
  add column image_path text
    check (image_path is null or (
      split_part(image_path, '/', 1) = organization_id::text
      and split_part(image_path, '/', 2) = 'personal'
      and split_part(image_path, '/', 3) = owner_id::text
      and split_part(image_path, '/', 4) = 'social_drafts'
    ));

grant update (image_path) on public.social_drafts to authenticated;
