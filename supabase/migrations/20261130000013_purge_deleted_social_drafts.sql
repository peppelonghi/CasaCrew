-- Casa Crew — pulizia definitiva delle bozze social eliminate (soft-delete).
--
-- Le bozze eliminate dal client restano con deleted_at valorizzato per il sync
-- local-first tra dispositivi. Questa funzione elimina fisicamente le righe
-- scadute (default 1 giorno).

create or replace function app.purge_deleted_social_drafts(
  retention interval default interval '1 day'
)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  removed_count integer;
begin
  delete from public.social_drafts
  where deleted_at is not null
    and deleted_at < now() - retention;

  get diagnostics removed_count = row_count;
  return removed_count;
end;
$$;

revoke all on function app.purge_deleted_social_drafts(interval) from public, anon, authenticated;
