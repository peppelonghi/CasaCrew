-- Casa Crew — "La tua squadra": una per utente, niente agenzia per ora.
--
-- Gli assistenti (da 1 a 3: marketing, clienti, visite) stanno in `members` come
-- array JSON. Il client lo valida; qui si controlla solo la forma minima.
-- Cancellazione: hard delete. Il ripristino ai default è un update.

create table public.crews (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null unique references auth.users on delete cascade default auth.uid(),
  name text not null check (char_length(name) between 1 and 48),
  motto text not null default '' check (char_length(motto) <= 90),
  voices_enabled boolean not null default true,
  members jsonb not null
    check (jsonb_typeof(members) = 'array' and jsonb_array_length(members) between 1 and 3),
  revision integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger crews_revision before update on public.crews
  for each row execute function app.bump_revision();

alter table public.crews enable row level security;

create policy crews_select on public.crews for select to authenticated
  using (owner_id = auth.uid());
create policy crews_insert on public.crews for insert to authenticated
  with check (owner_id = auth.uid());
create policy crews_update on public.crews for update to authenticated
  using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy crews_delete on public.crews for delete to authenticated
  using (owner_id = auth.uid());

-- Il proprietario non si sposta dopo la creazione.
revoke update on public.crews from authenticated;
grant update (name, motto, voices_enabled, members, revision)
  on public.crews to authenticated;
