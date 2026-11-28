-- Casa Crew — Assistente (chatbot): impostazioni, conversazioni, documenti, consumi.
-- Le chiamate a OpenAI le fa solo una Edge Function con service_role.

create type public.conversation_status as enum ('ready', 'responding', 'interrupted');
create type public.document_status as enum ('pending', 'indexing', 'ready', 'failed');
create type public.ai_usage_kind as enum ('chat', 'web_search', 'document_index', 'transcription');
create type public.ai_usage_status as enum ('reserved', 'settled', 'released');

-- ---------------------------------------------------------------------------
-- Impostazioni dell'assistente per agenzia
-- ---------------------------------------------------------------------------
create table public.assistant_settings (
  organization_id uuid primary key references public.organizations on delete cascade,
  assistant_name text not null default 'Assistente' check (char_length(assistant_name) between 1 and 40),
  instructions text not null default '' check (char_length(instructions) <= 8000),
  web_search_enabled boolean not null default true,
  documents_enabled boolean not null default true,
  -- Gestiti dal backend.
  model text not null default 'gpt-6-luna',
  openai_vector_store_id text,
  updated_at timestamptz not null default now()
);
create trigger assistant_settings_touch before update on public.assistant_settings
  for each row execute function app.touch_updated_at();

-- ---------------------------------------------------------------------------
-- Conversazioni e messaggi (prima: un array JSON per conversazione)
-- ---------------------------------------------------------------------------
create table public.conversations (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations on delete cascade,
  owner_id uuid not null references auth.users on delete cascade default auth.uid(),
  title text not null default 'Nuova conversazione' check (char_length(title) between 1 and 120),
  status public.conversation_status not null default 'ready',
  preview text not null default '' check (char_length(preview) <= 240),
  graphic_draft_id uuid,
  archived boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  foreign key (organization_id, graphic_draft_id)
    references public.graphic_drafts (organization_id, id) on delete set null (graphic_draft_id)
);
create index conversations_owner_idx on public.conversations (organization_id, owner_id, archived, updated_at desc);
create trigger conversations_touch before update on public.conversations
  for each row execute function app.touch_updated_at();

create table public.messages (
  id bigint generated always as identity primary key,
  conversation_id uuid not null references public.conversations on delete cascade,
  role text not null check (role in ('user', 'assistant')),
  content text not null check (char_length(content) between 1 and 20000),
  -- Fonti web/documenti: [{ "title": ..., "url": ... }]
  sources jsonb not null default '[]'::jsonb check (jsonb_typeof(sources) = 'array'),
  created_at timestamptz not null default now()
);
create index messages_conversation_idx on public.messages (conversation_id, id);

-- ---------------------------------------------------------------------------
-- Documenti aziendali per il chatbot
-- Path storage: knowledge/{org}/{file}
-- ---------------------------------------------------------------------------
create table public.knowledge_documents (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations on delete cascade,
  uploaded_by uuid references auth.users on delete set null default auth.uid(),
  name text not null check (char_length(name) between 1 and 160),
  mime text not null check (mime in ('application/pdf', 'text/plain')),
  bytes integer not null check (bytes > 0 and bytes <= 20971520),
  storage_path text not null unique check (split_part(storage_path, '/', 1) = organization_id::text),
  status public.document_status not null default 'pending',
  error text,
  openai_file_id text,
  archived boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index knowledge_documents_org_idx on public.knowledge_documents (organization_id, archived);
create trigger knowledge_documents_touch before update on public.knowledge_documents
  for each row execute function app.touch_updated_at();

-- ---------------------------------------------------------------------------
-- Consumi AI per agenzia, utente e mese (prima: somma globale senza mese)
-- ---------------------------------------------------------------------------
create table public.ai_usage (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations on delete cascade,
  user_id uuid references auth.users on delete set null,
  request_id uuid not null unique,
  kind public.ai_usage_kind not null,
  period date not null,
  micro_usd bigint not null check (micro_usd >= 0),
  status public.ai_usage_status not null default 'reserved',
  created_at timestamptz not null default now(),
  settled_at timestamptz
);
create index ai_usage_org_period_idx on public.ai_usage (organization_id, period);
create index ai_usage_user_period_idx on public.ai_usage (user_id, period);

create or replace function app.current_period()
returns date language sql stable as $$
  select (date_trunc('month', now() at time zone 'Europe/Rome'))::date;
$$;

-- Prenota il costo stimato prima della chiamata. Il lock sulla riga
-- dell'agenzia serializza le richieste parallele: niente sforamenti.
-- Idempotente su request_id.
create or replace function public.reserve_ai_usage(
  p_org uuid, p_user uuid, p_kind public.ai_usage_kind, p_estimate bigint, p_request uuid)
returns uuid language plpgsql security definer set search_path = '' as $$
declare
  v_period date := app.current_period();
  v_budget bigint;
  v_quota bigint;
  v_used bigint;
  v_id uuid;
begin
  if p_estimate < 0 then
    raise exception 'invalid_estimate' using errcode = '22023';
  end if;

  select id into v_id from public.ai_usage where request_id = p_request;
  if found then return v_id; end if;

  select ai_monthly_budget_micro_usd into v_budget
    from public.organizations where id = p_org for update;
  if not found then
    raise exception 'organization_not_found' using errcode = '22023';
  end if;

  select ai_monthly_quota_micro_usd into v_quota
    from public.memberships where organization_id = p_org and user_id = p_user;
  if not found then
    raise exception 'not_a_member' using errcode = '42501';
  end if;

  select coalesce(sum(micro_usd), 0) into v_used
    from public.ai_usage
   where organization_id = p_org and period = v_period and status <> 'released';
  if v_used + p_estimate > v_budget then
    raise exception 'organization_budget_exceeded' using errcode = 'P0001';
  end if;

  if v_quota is not null then
    select coalesce(sum(micro_usd), 0) into v_used
      from public.ai_usage
     where organization_id = p_org and user_id = p_user
       and period = v_period and status <> 'released';
    if v_used + p_estimate > v_quota then
      raise exception 'user_quota_exceeded' using errcode = 'P0001';
    end if;
  end if;

  insert into public.ai_usage (organization_id, user_id, request_id, kind, period, micro_usd)
  values (p_org, p_user, p_request, p_kind, v_period, p_estimate)
  returning id into v_id;
  return v_id;
end;
$$;

-- Registra il costo reale a fine chiamata.
create or replace function public.settle_ai_usage(p_id uuid, p_actual bigint)
returns void language sql security definer set search_path = '' as $$
  update public.ai_usage
     set micro_usd = greatest(p_actual, 0), status = 'settled', settled_at = now()
   where id = p_id and status = 'reserved';
$$;

-- Annulla una prenotazione (chiamata fallita prima del provider).
create or replace function public.release_ai_usage(p_id uuid)
returns void language sql security definer set search_path = '' as $$
  update public.ai_usage
     set status = 'released', settled_at = now()
   where id = p_id and status = 'reserved';
$$;

-- Prenotazioni rimaste appese (crash della funzione): da lanciare con cron.
create or replace function public.release_stale_ai_reservations(p_older_than interval default interval '15 minutes')
returns integer language plpgsql security definer set search_path = '' as $$
declare v_count integer;
begin
  update public.ai_usage
     set status = 'released', settled_at = now()
   where status = 'reserved' and created_at < now() - p_older_than;
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

-- Riepilogo per l'interfaccia: quanto ho usato io e l'agenzia questo mese.
create or replace function public.my_ai_usage(p_org uuid)
returns table (organization_used bigint, organization_budget bigint, user_used bigint, user_quota bigint)
language sql stable security definer set search_path = '' as $$
  select
    (select coalesce(sum(u.micro_usd), 0) from public.ai_usage u
      where u.organization_id = p_org and u.period = app.current_period() and u.status <> 'released'),
    o.ai_monthly_budget_micro_usd,
    (select coalesce(sum(u.micro_usd), 0) from public.ai_usage u
      where u.organization_id = p_org and u.user_id = auth.uid()
        and u.period = app.current_period() and u.status <> 'released'),
    m.ai_monthly_quota_micro_usd
  from public.organizations o
  join public.memberships m on m.organization_id = o.id and m.user_id = auth.uid()
  where o.id = p_org;
$$;

revoke execute on function public.reserve_ai_usage(uuid, uuid, public.ai_usage_kind, bigint, uuid) from public, anon, authenticated;
revoke execute on function public.settle_ai_usage(uuid, bigint) from public, anon, authenticated;
revoke execute on function public.release_ai_usage(uuid) from public, anon, authenticated;
revoke execute on function public.release_stale_ai_reservations(interval) from public, anon, authenticated;
grant execute on function public.reserve_ai_usage(uuid, uuid, public.ai_usage_kind, bigint, uuid) to service_role;
grant execute on function public.settle_ai_usage(uuid, bigint) to service_role;
grant execute on function public.release_ai_usage(uuid) to service_role;
grant execute on function public.release_stale_ai_reservations(interval) to service_role;
revoke execute on function public.my_ai_usage(uuid) from public, anon;
grant execute on function public.my_ai_usage(uuid) to authenticated;

-- ---------------------------------------------------------------------------
-- RLS
-- ---------------------------------------------------------------------------
alter table public.assistant_settings enable row level security;
alter table public.conversations enable row level security;
alter table public.messages enable row level security;
alter table public.knowledge_documents enable row level security;
alter table public.ai_usage enable row level security;

create policy assistant_settings_select on public.assistant_settings for select to authenticated
  using (app.is_member(organization_id));
create policy assistant_settings_update on public.assistant_settings for update to authenticated
  using (app.is_admin(organization_id)) with check (app.is_admin(organization_id));
revoke insert, update, delete on public.assistant_settings from authenticated;
grant update (assistant_name, instructions, web_search_enabled, documents_enabled)
  on public.assistant_settings to authenticated;

-- Conversazioni: private dell'utente (nemmeno l'admin le legge).
create policy conversations_select on public.conversations for select to authenticated
  using (owner_id = auth.uid());
create policy conversations_insert on public.conversations for insert to authenticated
  with check (owner_id = auth.uid() and app.is_member(organization_id));
create policy conversations_update on public.conversations for update to authenticated
  using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy conversations_delete on public.conversations for delete to authenticated
  using (owner_id = auth.uid());
revoke update on public.conversations from authenticated;
grant update (title, archived, graphic_draft_id) on public.conversations to authenticated;

-- Messaggi: l'utente legge i suoi; scrive solo messaggi 'user'.
-- Le risposte 'assistant' le inserisce la Edge Function.
create policy messages_select on public.messages for select to authenticated
  using (exists (select 1 from public.conversations c
                 where c.id = conversation_id and c.owner_id = auth.uid()));
create policy messages_insert on public.messages for insert to authenticated
  with check (role = 'user' and exists (select 1 from public.conversations c
                 where c.id = conversation_id and c.owner_id = auth.uid()));
revoke update, delete on public.messages from authenticated;

-- Documenti: tutta l'agenzia vede l'elenco; solo l'admin carica e modifica.
create policy knowledge_select on public.knowledge_documents for select to authenticated
  using (app.is_member(organization_id));
create policy knowledge_insert on public.knowledge_documents for insert to authenticated
  with check (app.is_admin(organization_id) and status = 'pending' and openai_file_id is null);
create policy knowledge_update on public.knowledge_documents for update to authenticated
  using (app.is_admin(organization_id)) with check (app.is_admin(organization_id));
create policy knowledge_delete on public.knowledge_documents for delete to authenticated
  using (app.is_admin(organization_id));
revoke update on public.knowledge_documents from authenticated;
grant update (name, archived) on public.knowledge_documents to authenticated;

-- Consumi: ognuno vede i propri, l'admin quelli dell'agenzia. Scrive solo il backend.
create policy ai_usage_select on public.ai_usage for select to authenticated
  using (user_id = auth.uid() or app.is_admin(organization_id));
revoke insert, update, delete on public.ai_usage from authenticated;
