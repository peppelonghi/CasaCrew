-- Casa Crew — le firme dell'agente, una per sezione.
--
-- Come la vecchia app, dove ogni sezione teneva la sua firma nel lavoro
-- salvato dell'account: compilata una volta, ritrovata a ogni nuova grafica o
-- nuovo post e su ogni dispositivo.
--
-- kind = 'property': Studio Grafiche → name, role, contact.
-- kind = 'topic':    Contenuti social → signature_text (testo libero, ≤ 220).
-- Ritratto e logo: 'demo:…' (immagini dell'app) oppure il percorso nel
-- bucket `media` ({org}/personal/{user}/signatures/…).
--
-- L'id lo decide il client (uuid v5 di utente + kind): ogni dispositivo
-- scrive sulla stessa riga. Niente cancellazione: si modifica e basta.

create table public.agent_signatures (
  id uuid primary key,
  owner_id uuid not null references auth.users on delete cascade default auth.uid(),
  kind text not null check (kind in ('property', 'topic')),
  name text check (char_length(name) <= 55),
  role text check (char_length(role) <= 55),
  contact text check (char_length(contact) <= 80),
  signature_text text check (char_length(signature_text) <= 220),
  portrait_ref text check (char_length(portrait_ref) <= 300),
  portrait_scale real check (portrait_scale between 50 and 200),
  portrait_x real check (portrait_x between -100 and 100),
  portrait_y real check (portrait_y between -100 and 100),
  logo_ref text check (char_length(logo_ref) <= 300),
  logo_on_dark boolean,
  revision integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (owner_id, kind)
);

create trigger agent_signatures_revision before update on public.agent_signatures
  for each row execute function app.bump_revision();

alter table public.agent_signatures enable row level security;

create policy agent_signatures_select on public.agent_signatures for select to authenticated
  using (owner_id = auth.uid());
create policy agent_signatures_insert on public.agent_signatures for insert to authenticated
  with check (owner_id = auth.uid());
create policy agent_signatures_update on public.agent_signatures for update to authenticated
  using (owner_id = auth.uid()) with check (owner_id = auth.uid());

-- Il proprietario non cambia dopo la creazione. `kind` è scrivibile solo
-- perché il client lo rimanda uguale a ogni salvataggio.
revoke update on public.agent_signatures from authenticated;
grant update (kind, name, role, contact, signature_text, portrait_ref, portrait_scale, portrait_x,
  portrait_y, logo_ref, logo_on_dark, revision)
  on public.agent_signatures to authenticated;
