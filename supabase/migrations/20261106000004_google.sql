-- Casa Crew — Google Calendar in sola lettura.
-- Un solo collegamento per utente e agenzia (prima: due flussi e sei tabelle).
-- I token sono cifrati dalla Edge Function (AES-GCM, chiave nei secrets):
-- il database non vede mai token in chiaro. Le tabelle non hanno policy per
-- gli utenti: le legge e scrive solo il backend con service_role.

create table public.google_connections (
  user_id uuid not null references auth.users on delete cascade,
  organization_id uuid not null references public.organizations on delete cascade,
  google_email text,
  scopes text[] not null default '{}',
  tokens_ciphertext text not null,
  key_version smallint not null default 1,
  connected_at timestamptz not null default now(),
  last_used_at timestamptz,
  primary key (user_id, organization_id)
);

create table public.oauth_states (
  state_hash text primary key,
  user_id uuid not null references auth.users on delete cascade,
  organization_id uuid not null references public.organizations on delete cascade,
  code_verifier_ciphertext text not null,
  return_to text not null default '/' check (return_to like '/%' and return_to not like '//%'),
  expires_at timestamptz not null default now() + interval '10 minutes',
  created_at timestamptz not null default now()
);
create index oauth_states_expiry_idx on public.oauth_states (expires_at);

alter table public.google_connections enable row level security;
alter table public.oauth_states enable row level security;
revoke all on public.google_connections, public.oauth_states from anon, authenticated;

-- Stato visibile all'utente, senza token.
create or replace function public.my_google_connection(p_org uuid)
returns table (connected boolean, google_email text, scopes text[], connected_at timestamptz)
language sql stable security definer set search_path = '' as $$
  select true, g.google_email, g.scopes, g.connected_at
    from public.google_connections g
   where g.user_id = auth.uid() and g.organization_id = p_org
  union all
  select false, null, '{}'::text[], null
   where not exists (select 1 from public.google_connections g
                     where g.user_id = auth.uid() and g.organization_id = p_org);
$$;
revoke execute on function public.my_google_connection(uuid) from public, anon;
grant execute on function public.my_google_connection(uuid) to authenticated;
