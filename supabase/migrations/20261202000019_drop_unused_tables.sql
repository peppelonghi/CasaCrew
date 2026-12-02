-- Casa Crew — pulizia dello schema.
--
-- Togliamo le tabelle create in anticipo (schema iniziale) che l'app Flutter
-- non usa: bozze grafiche, immobili, template, file, assistente AI.
-- Le bozze vivono tutte in `social_drafts`, le firme in `agent_signatures`.
--
-- NON si toccano: utenti (auth.users), organizations, memberships, profiles,
-- invitations, plans, subscriptions (paywall in app.can_write), crews,
-- social_drafts, agent_signatures. I file nello Storage restano.
-- I dati delle tabelle eliminate vanno persi: scelta voluta.

-- 1. social_drafts non punta più a graphic_drafts né ad assets.
--    (Togliere le colonne elimina anche le foreign key composte.)
alter table public.social_drafts
  drop column if exists graphic_draft_id,
  drop column if exists image_asset_id;

-- 2. Tabelle (cascade: porta via policy, trigger e foreign key collegati).
drop table if exists public.graphic_drafts cascade;
drop table if exists public.property_photos cascade;
drop table if exists public.properties cascade;
drop table if exists public.templates cascade;
drop table if exists public.assets cascade;
drop table if exists public.messages cascade;
drop table if exists public.conversations cascade;
drop table if exists public.knowledge_documents cascade;
drop table if exists public.assistant_settings cascade;
drop table if exists public.ai_usage cascade;

-- 3. Funzioni che servivano solo a quelle tabelle.
drop function if exists public.reserve_ai_usage(uuid, uuid, public.ai_usage_kind, bigint, uuid);
drop function if exists public.settle_ai_usage(uuid, bigint);
drop function if exists public.release_ai_usage(uuid);
drop function if exists public.release_stale_ai_reservations(interval);
drop function if exists public.my_ai_usage(uuid);
drop function if exists public.my_ai_usage();
drop function if exists app.current_period();
drop function if exists app.template_usable(uuid, uuid);

-- 4. Tipi enum rimasti senza tabelle.
--    (graphic_format resta: lo usa social_drafts.format.)
drop type if exists public.asset_kind;
drop type if exists public.asset_scope;
drop type if exists public.property_type;
drop type if exists public.contract_type;
drop type if exists public.draft_kind;
drop type if exists public.conversation_status;
drop type if exists public.document_status;
drop type if exists public.ai_usage_kind;
drop type if exists public.ai_usage_status;
