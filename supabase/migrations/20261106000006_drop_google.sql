-- Google Calendar si legge direttamente dall'app (google_sign_in, scope
-- calendar.readonly): nessun token di Google nel database.
drop function if exists public.my_google_connection(uuid);
drop table if exists public.oauth_states;
drop table if exists public.google_connections;
