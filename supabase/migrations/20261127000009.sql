-- Casa Crew — abbonamento personale.
-- Paga la persona (consulente/dipendente), non l'agenzia.
-- L'agenzia resta lo spazio condiviso (logo, colori, template, file comuni)
-- e la accende la piattaforma (create_organization, solo backend).
--
-- Regole:
--   * creare o modificare contenuti richiede: abbonamento personale attivo
--     + agenzia attiva. Leggere i propri dati resta sempre possibile;
--   * il budget AI è per utente e viene dal suo piano;
--   * plans e subscriptions le scrive solo il backend (webhook Stripe).

-- ---------------------------------------------------------------------------
-- Piani
-- ---------------------------------------------------------------------------
create table public.plans (
  id text primary key check (id ~ '^[a-z0-9_]{2,30}$'),
  name text not null check (char_length(name) between 1 and 40),
  -- Prezzo mostrato in app (centesimi di euro, IVA esclusa). Il prezzo vero è su Stripe.
  monthly_price_cents integer check (monthly_price_cents >= 0),
  ai_monthly_budget_micro_usd bigint not null check (ai_monthly_budget_micro_usd >= 0),
  storage_mb integer not null default 1024 check (storage_mb > 0),
  stripe_price_id text unique,
  active boolean not null default true,
  sort_order smallint not null default 0,
  created_at timestamptz not null default now()
);

-- Valori provvisori: prezzi e limiti si decidono prima del lancio.
insert into public.plans (id, name, monthly_price_cents, ai_monthly_budget_micro_usd, storage_mb, sort_order)
values
  ('base', 'Base', null, 1000000, 1024, 1),
  ('pro',  'Pro',  null, 5000000, 5120, 2);

-- ---------------------------------------------------------------------------
-- Abbonamenti (uno per utente)
-- ---------------------------------------------------------------------------
create type public.subscription_status as enum ('trialing', 'active', 'past_due', 'canceled');

create table public.subscriptions (
  user_id uuid primary key references auth.users on delete cascade,
  plan_id text not null references public.plans,
  status public.subscription_status not null default 'trialing',
  trial_ends_at timestamptz,
  current_period_end timestamptz,
  cancel_at_period_end boolean not null default false,
  stripe_customer_id text unique,
  stripe_subscription_id text unique,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (status <> 'trialing' or trial_ends_at is not null)
);
create trigger subscriptions_touch before update on public.subscriptions
  for each row execute function app.touch_updated_at();

alter table public.plans enable row level security;
alter table public.subscriptions enable row level security;

create policy plans_select on public.plans for select to authenticated using (active);
create policy subscriptions_select on public.subscriptions for select to authenticated
  using (user_id = auth.uid());
revoke insert, update, delete on public.plans, public.subscriptions from anon, authenticated;

-- Abbonamento valido: in prova non scaduta, attivo, o pagamento in ritardo
-- (Stripe ritenta l'addebito per qualche giorno: non blocchiamo subito).
create or replace function app.subscription_is_valid(p_user uuid)
returns boolean language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from public.subscriptions s
     where s.user_id = p_user
       and case s.status
             when 'trialing' then s.trial_ends_at > now()
             when 'active'   then s.current_period_end is null or s.current_period_end > now()
             when 'past_due' then true
             else false
           end
  );
$$;

create or replace function app.has_active_subscription()
returns boolean language sql stable as $$
  select app.subscription_is_valid(auth.uid());
$$;

-- ---------------------------------------------------------------------------
-- Agenzie: interruttore e branding caricato dall'app dopo il login
-- ---------------------------------------------------------------------------
alter table public.organizations
  add column active boolean not null default true,
  add column primary_color text not null default '#162434' check (primary_color ~* '^#[0-9a-f]{6}$');

-- Il tetto AI per agenzia diventa facoltativo (limite di sicurezza): di default
-- conta solo il budget personale del piano.
alter table public.organizations
  alter column ai_monthly_budget_micro_usd drop not null,
  alter column ai_monthly_budget_micro_usd set default null;
update public.organizations set ai_monthly_budget_micro_usd = null;

grant update (name, accent_color, primary_color, logo_light_path, logo_dark_path)
  on public.organizations to authenticated;

create or replace function app.org_is_active(org uuid)
returns boolean language sql stable security definer set search_path = '' as $$
  select coalesce((select o.active from public.organizations o where o.id = org), false);
$$;

-- Può scrivere contenuti in questa agenzia: membro + agenzia attiva + abbonamento.
create or replace function app.can_write(org uuid)
returns boolean language sql stable as $$
  select app.is_member(org) and app.org_is_active(org) and app.has_active_subscription();
$$;

grant execute on function app.subscription_is_valid(uuid), app.has_active_subscription(),
  app.org_is_active(uuid), app.can_write(uuid) to authenticated, service_role;

-- ---------------------------------------------------------------------------
-- Policy restrittive: si sommano (AND) a quelle esistenti su insert e update.
-- Delete e select non cambiano: chi non paga vede e cancella i suoi dati.
-- ---------------------------------------------------------------------------
create policy assets_paywall_ins on public.assets as restrictive for insert to authenticated
  with check (app.can_write(organization_id));
create policy assets_paywall_upd on public.assets as restrictive for update to authenticated
  using (app.can_write(organization_id)) with check (app.can_write(organization_id));

create policy templates_paywall_ins on public.templates as restrictive for insert to authenticated
  with check (app.can_write(organization_id));
create policy templates_paywall_upd on public.templates as restrictive for update to authenticated
  using (app.can_write(organization_id)) with check (app.can_write(organization_id));

create policy properties_paywall_ins on public.properties as restrictive for insert to authenticated
  with check (app.can_write(organization_id));
create policy properties_paywall_upd on public.properties as restrictive for update to authenticated
  using (app.can_write(organization_id)) with check (app.can_write(organization_id));

create policy property_photos_paywall_ins on public.property_photos as restrictive for insert to authenticated
  with check (app.can_write(organization_id));
create policy property_photos_paywall_upd on public.property_photos as restrictive for update to authenticated
  using (app.can_write(organization_id)) with check (app.can_write(organization_id));

create policy graphic_drafts_paywall_ins on public.graphic_drafts as restrictive for insert to authenticated
  with check (app.can_write(organization_id));
create policy graphic_drafts_paywall_upd on public.graphic_drafts as restrictive for update to authenticated
  using (app.can_write(organization_id)) with check (app.can_write(organization_id));

create policy social_drafts_paywall_ins on public.social_drafts as restrictive for insert to authenticated
  with check (app.can_write(organization_id));
create policy social_drafts_paywall_upd on public.social_drafts as restrictive for update to authenticated
  using (app.can_write(organization_id)) with check (app.can_write(organization_id));

create policy conversations_paywall_ins on public.conversations as restrictive for insert to authenticated
  with check (app.can_write(organization_id));

create policy messages_paywall_ins on public.messages as restrictive for insert to authenticated
  with check (exists (select 1 from public.conversations c
                      where c.id = conversation_id and app.can_write(c.organization_id)));

create policy knowledge_paywall_ins on public.knowledge_documents as restrictive for insert to authenticated
  with check (app.can_write(organization_id));
create policy knowledge_paywall_upd on public.knowledge_documents as restrictive for update to authenticated
  using (app.can_write(organization_id)) with check (app.can_write(organization_id));

create policy assistant_settings_paywall_upd on public.assistant_settings as restrictive for update to authenticated
  using (app.can_write(organization_id)) with check (app.can_write(organization_id));

-- Upload file: stessa regola sul bucket media e knowledge.
create policy storage_paywall_ins on storage.objects as restrictive for insert to authenticated
  with check (bucket_id not in ('media', 'knowledge')
              or app.can_write(app.try_uuid((storage.foldername(name))[1])));
create policy storage_paywall_upd on storage.objects as restrictive for update to authenticated
  using (bucket_id not in ('media', 'knowledge')
         or app.can_write(app.try_uuid((storage.foldername(name))[1])))
  with check (bucket_id not in ('media', 'knowledge')
              or app.can_write(app.try_uuid((storage.foldername(name))[1])));

-- ---------------------------------------------------------------------------
-- Registrazione: profilo + prova gratuita di 14 giorni sul piano base
-- ---------------------------------------------------------------------------
create or replace function app.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (user_id, full_name)
  values (new.id, nullif(new.raw_user_meta_data ->> 'full_name', ''))
  on conflict (user_id) do nothing;

  insert into public.subscriptions (user_id, plan_id, status, trial_ends_at)
  values (new.id, 'base', 'trialing', now() + interval '14 days')
  on conflict (user_id) do nothing;
  return new;
end;
$$;

-- Utenti già registrati: stessa prova.
insert into public.subscriptions (user_id, plan_id, status, trial_ends_at)
select id, 'base', 'trialing', now() + interval '14 days' from auth.users
on conflict (user_id) do nothing;

-- ---------------------------------------------------------------------------
-- Budget AI per utente (dal piano), tetto di agenzia solo se impostato
-- ---------------------------------------------------------------------------
create or replace function public.reserve_ai_usage(
  p_org uuid, p_user uuid, p_kind public.ai_usage_kind, p_estimate bigint, p_request uuid)
returns uuid language plpgsql security definer set search_path = '' as $$
declare
  v_period date := app.current_period();
  v_org_budget bigint;
  v_org_active boolean;
  v_user_budget bigint;
  v_quota bigint;
  v_used bigint;
  v_id uuid;
  v_status public.ai_usage_status;
begin
  if p_estimate < 0 then
    raise exception 'invalid_estimate' using errcode = '22023';
  end if;

  select id, status into v_id, v_status from public.ai_usage where request_id = p_request;
  if found then
    if v_status <> 'reserved' then
      raise exception 'duplicate_request' using errcode = '22023';
    end if;
    return v_id;
  end if;

  select ai_monthly_budget_micro_usd, active into v_org_budget, v_org_active
    from public.organizations where id = p_org;
  if not found then
    raise exception 'organization_not_found' using errcode = '22023';
  end if;
  if not v_org_active then
    raise exception 'organization_inactive' using errcode = 'P0001';
  end if;

  select ai_monthly_quota_micro_usd into v_quota
    from public.memberships where organization_id = p_org and user_id = p_user;
  if not found then
    raise exception 'not_a_member' using errcode = '42501';
  end if;

  if not app.subscription_is_valid(p_user) then
    raise exception 'subscription_inactive' using errcode = 'P0001';
  end if;

  -- Lock sull'abbonamento: serializza le richieste parallele dello stesso utente.
  select p.ai_monthly_budget_micro_usd into v_user_budget
    from public.subscriptions s join public.plans p on p.id = s.plan_id
   where s.user_id = p_user
     for update of s;

  select coalesce(sum(micro_usd), 0) into v_used
    from public.ai_usage
   where user_id = p_user and period = v_period and status <> 'released';
  if v_used + p_estimate > least(v_user_budget, coalesce(v_quota, v_user_budget)) then
    raise exception 'user_budget_exceeded' using errcode = 'P0001';
  end if;

  if v_org_budget is not null then
    perform 1 from public.organizations where id = p_org for update;
    select coalesce(sum(micro_usd), 0) into v_used
      from public.ai_usage
     where organization_id = p_org and period = v_period and status <> 'released';
    if v_used + p_estimate > v_org_budget then
      raise exception 'organization_budget_exceeded' using errcode = 'P0001';
    end if;
  end if;

  insert into public.ai_usage (organization_id, user_id, request_id, kind, period, micro_usd)
  values (p_org, p_user, p_request, p_kind, v_period, p_estimate)
  returning id into v_id;
  return v_id;
end;
$$;

-- Riepilogo per l'app: il mio consumo, il mio budget, il mio abbonamento.
drop function if exists public.my_ai_usage(uuid);
create function public.my_ai_usage()
returns table (used_micro_usd bigint, budget_micro_usd bigint, plan_id text,
               status public.subscription_status, valid boolean)
language sql stable security definer set search_path = '' as $$
  select
    (select coalesce(sum(u.micro_usd), 0) from public.ai_usage u
      where u.user_id = auth.uid() and u.period = app.current_period() and u.status <> 'released'),
    p.ai_monthly_budget_micro_usd,
    s.plan_id,
    s.status,
    app.subscription_is_valid(auth.uid())
  from public.subscriptions s
  join public.plans p on p.id = s.plan_id
  where s.user_id = auth.uid();
$$;
revoke execute on function public.my_ai_usage() from public, anon;
grant execute on function public.my_ai_usage() to authenticated;
