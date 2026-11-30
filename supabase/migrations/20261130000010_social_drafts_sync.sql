-- Casa Crew — bozze social local-first.
-- L'app salva le bozze prima sul dispositivo e le invia quando c'è rete
-- (motore in packages/casacrew_data/lib/src/sync, vedi docs/SYNC.md).
--
-- Cosa usa il sync di quello che c'è già:
--   * id uuid generato dal client (il default resta per chi non lo manda);
--   * revision + app.bump_revision(): è la versione della riga; il client
--     manda quella letta, se è cambiata l'update fallisce con 40001 = conflitto;
--   * i vincoli (check, chiavi esterne) e il trigger = rifiuti con il nome
--     della regola.
--
-- Cosa manca: una bozza cancellata senza rete deve arrivare al server e agli
-- altri dispositivi come modifica, non sparire. Quindi la cancellazione
-- diventa un campo: deleted_at.

alter table public.social_drafts add column deleted_at timestamptz;

-- Il client può segnare (e annullare) la cancellazione; tutto il resto dei
-- permessi di update resta com'è.
grant update (deleted_at) on public.social_drafts to authenticated;
