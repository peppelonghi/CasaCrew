-- Casa Crew — bozze social: ognuno vede e modifica solo le sue.
--
-- Prima un admin dell'agenzia poteva leggere le bozze degli altri membri
-- (ma non modificarle): l'app le mostrava e il salvataggio veniva rifiutato.
-- Ora lettura, modifica e cancellazione sono solo del proprietario, admin
-- compresi. Inserimento invariato: proprietario e membro dell'agenzia.

drop policy if exists social_drafts_select on public.social_drafts;
create policy social_drafts_select on public.social_drafts for select to authenticated
  using (owner_id = auth.uid());
