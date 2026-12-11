-- Casa Crew — niente paywall.
--
-- La 20261127000009 bloccava creare e modificare dati senza abbonamento
-- valido o con agenzia non attiva (policy restrittive `*_paywall_*`).
-- Non lo vogliamo: chi è membro dell'agenzia scrive i suoi dati e basta.
-- Le policy delle altre tabelle sono già sparite con la 20261202000019.
--
-- Restano (non bloccano niente): plans, subscriptions, la prova creata alla
-- registrazione, organizations.active e le funzioni app.can_write & co.

drop policy if exists social_drafts_paywall_ins on public.social_drafts;
drop policy if exists social_drafts_paywall_upd on public.social_drafts;
drop policy if exists storage_paywall_ins on storage.objects;
drop policy if exists storage_paywall_upd on storage.objects;
