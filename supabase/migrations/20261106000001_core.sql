-- Casa Crew — nucleo: agenzie, membri, profili, inviti.
-- Ogni dato applicativo appartiene a una organizzazione (agenzia).
-- L'isolamento tra agenzie è applicato da RLS, non dal client.

create extension if not exists pgcrypto with schema extensions;

create schema if not exists app;
grant usage on schema app to anon, authenticated, service_role;

create type public.member_role as enum ('owner', 'admin', 'member');

-- ---------------------------------------------------------------------------
-- Tabelle
-- ---------------------------------------------------------------------------

create table public.organizations (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 80),
  slug text unique check (slug ~ '^[a-z0-9-]{3,40}$'),
  accent_color text not null default '#e52529' check (accent_color ~* '^#[0-9a-f]{6}$'),
  logo_light_path text,
  logo_dark_path text,
  -- Tetto mensile AI dell'agenzia, in micro-USD (5 USD di default).
  ai_monthly_budget_micro_usd bigint not null default 5000000 check (ai_monthly_budget_micro_usd >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.memberships (
  organization_id uuid not null references public.organizations on delete cascade,
  user_id uuid not null references auth.users on delete cascade,
  role public.member_role not null default 'member',
  -- Quota personale opzionale dentro il tetto dell'agenzia.
  ai_monthly_quota_micro_usd bigint check (ai_monthly_quota_micro_usd >= 0),
  created_at timestamptz not null default now(),
  primary key (organization_id, user_id)
);
create index memberships_user_idx on public.memberships (user_id);

create table public.profiles (
  user_id uuid primary key references auth.users on delete cascade,
  full_name text check (char_length(full_name) <= 80),
  role_title text check (char_length(role_title) <= 55),
  phone text check (char_length(phone) <= 40),
  contact_line text check (char_length(contact_line) <= 80),
  signature text check (char_length(signature) <= 220),
  portrait_path text,
  portrait_layout jsonb not null default '{}'::jsonb check (jsonb_typeof(portrait_layout) = 'object'),
  default_organization_id uuid references public.organizations on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.invitations (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations on delete cascade,
  email text not null check (email = lower(email) and email like '%@%'),
  role public.member_role not null default 'member' check (role <> 'owner'),
  token_hash text not null unique,
  invited_by uuid references auth.users on delete set null,
  expires_at timestamptz not null default now() + interval '7 days',
  accepted_at timestamptz,
  created_at timestamptz not null default now()
);
create index invitations_org_idx on public.invitations (organization_id);

-- ---------------------------------------------------------------------------
-- Funzioni di supporto (usate dalle policy)
-- ---------------------------------------------------------------------------

create or replace function app.is_member(org uuid)
returns boolean language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from public.memberships m
    where m.organization_id = org and m.user_id = auth.uid()
  );
$$;

create or replace function app.is_admin(org uuid)
returns boolean language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from public.memberships m
    where m.organization_id = org and m.user_id = auth.uid()
      and m.role in ('owner', 'admin')
  );
$$;

create or replace function app.shares_org(other uuid)
returns boolean language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from public.memberships a
    join public.memberships b on b.organization_id = a.organization_id
    where a.user_id = auth.uid() and b.user_id = other
  );
$$;

-- Converte testo in uuid senza errori (per i path dello storage).
create or replace function app.try_uuid(value text)
returns uuid language plpgsql immutable as $$
begin
  return value::uuid;
exception when others then
  return null;
end;
$$;

grant execute on all functions in schema app to anon, authenticated, service_role;

-- updated_at automatico.
create or replace function app.touch_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

-- Concorrenza ottimistica: il client invia la revisione che ha letto.
-- Se nel frattempo qualcuno ha salvato, l'update fallisce con 40001.
create or replace function app.bump_revision()
returns trigger language plpgsql as $$
begin
  if new.revision is distinct from old.revision then
    raise exception 'version_conflict'
      using errcode = '40001',
            hint = 'Il contenuto è stato modificato altrove. Ricarica e riprova.';
  end if;
  new.revision := old.revision + 1;
  new.updated_at := now();
  return new;
end;
$$;

create trigger organizations_touch before update on public.organizations
  for each row execute function app.touch_updated_at();
create trigger profiles_touch before update on public.profiles
  for each row execute function app.touch_updated_at();

-- Profilo creato alla registrazione.
create or replace function app.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (user_id, full_name)
  values (new.id, nullif(new.raw_user_meta_data ->> 'full_name', ''))
  on conflict (user_id) do nothing;
  return new;
end;
$$;

create trigger on_auth_user_created after insert on auth.users
  for each row execute function app.handle_new_user();

-- ---------------------------------------------------------------------------
-- RPC
-- ---------------------------------------------------------------------------

-- Creazione agenzia: solo backend (provisioning commerciale), non dal client.
create or replace function public.create_organization(p_name text, p_owner uuid)
returns uuid language plpgsql security definer set search_path = '' as $$
declare v_org uuid;
begin
  insert into public.organizations (name) values (p_name) returning id into v_org;
  insert into public.memberships (organization_id, user_id, role) values (v_org, p_owner, 'owner');
  insert into public.assistant_settings (organization_id) values (v_org);
  update public.profiles
     set default_organization_id = coalesce(default_organization_id, v_org)
   where user_id = p_owner;
  return v_org;
end;
$$;

-- L'admin crea un invito; il token in chiaro viene restituito una sola volta.
create or replace function public.create_invitation(p_org uuid, p_email text, p_role public.member_role default 'member')
returns text language plpgsql security definer set search_path = '' as $$
declare v_token text;
begin
  if not app.is_admin(p_org) then
    raise exception 'forbidden' using errcode = '42501';
  end if;
  if p_role = 'owner' then
    raise exception 'invalid_role' using errcode = '22023';
  end if;
  v_token := encode(extensions.gen_random_bytes(24), 'hex');
  insert into public.invitations (organization_id, email, role, token_hash, invited_by)
  values (p_org, lower(trim(p_email)), p_role,
          encode(extensions.digest(v_token, 'sha256'), 'hex'), auth.uid());
  return v_token;
end;
$$;

-- L'utente invitato accetta: l'email dell'account deve coincidere.
create or replace function public.accept_invitation(p_token text)
returns uuid language plpgsql security definer set search_path = '' as $$
declare v_inv public.invitations;
begin
  if auth.uid() is null then
    raise exception 'not_authenticated' using errcode = '42501';
  end if;
  select * into v_inv from public.invitations
   where token_hash = encode(extensions.digest(p_token, 'sha256'), 'hex')
   for update;
  if not found or v_inv.accepted_at is not null or v_inv.expires_at < now() then
    raise exception 'invitation_invalid' using errcode = '22023';
  end if;
  if v_inv.email <> lower(coalesce(auth.jwt() ->> 'email', '')) then
    raise exception 'invitation_email_mismatch' using errcode = '42501';
  end if;
  insert into public.memberships (organization_id, user_id, role)
  values (v_inv.organization_id, auth.uid(), v_inv.role)
  on conflict (organization_id, user_id) do nothing;
  update public.invitations set accepted_at = now() where id = v_inv.id;
  update public.profiles
     set default_organization_id = coalesce(default_organization_id, v_inv.organization_id)
   where user_id = auth.uid();
  return v_inv.organization_id;
end;
$$;

revoke execute on function public.create_organization(text, uuid) from public, anon, authenticated;
grant execute on function public.create_organization(text, uuid) to service_role;
revoke execute on function public.create_invitation(uuid, text, public.member_role) from public, anon;
revoke execute on function public.accept_invitation(text) from public, anon;
grant execute on function public.create_invitation(uuid, text, public.member_role) to authenticated;
grant execute on function public.accept_invitation(text) to authenticated;

-- ---------------------------------------------------------------------------
-- RLS
-- ---------------------------------------------------------------------------

alter table public.organizations enable row level security;
alter table public.memberships enable row level security;
alter table public.profiles enable row level security;
alter table public.invitations enable row level security;

create policy org_select on public.organizations for select to authenticated
  using (app.is_member(id));
create policy org_update on public.organizations for update to authenticated
  using (app.is_admin(id)) with check (app.is_admin(id));
-- Il budget AI lo cambia solo il backend.
revoke update on public.organizations from authenticated;
grant update (name, accent_color, logo_light_path, logo_dark_path) on public.organizations to authenticated;

create policy members_select on public.memberships for select to authenticated
  using (app.is_member(organization_id));
create policy members_update on public.memberships for update to authenticated
  using (app.is_admin(organization_id) and role <> 'owner')
  with check (app.is_admin(organization_id) and role <> 'owner');
create policy members_delete on public.memberships for delete to authenticated
  using (role <> 'owner' and (app.is_admin(organization_id) or user_id = auth.uid()));

create policy profiles_select on public.profiles for select to authenticated
  using (user_id = auth.uid() or app.shares_org(user_id));
create policy profiles_insert on public.profiles for insert to authenticated
  with check (user_id = auth.uid());
create policy profiles_update on public.profiles for update to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid()
              and (default_organization_id is null or app.is_member(default_organization_id)));

create policy invitations_select on public.invitations for select to authenticated
  using (app.is_admin(organization_id));
create policy invitations_delete on public.invitations for delete to authenticated
  using (app.is_admin(organization_id));
