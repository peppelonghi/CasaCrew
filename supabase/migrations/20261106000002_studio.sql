-- Casa Crew — Studio: file, template, immobili, bozze grafiche e social.
-- Nessuna AI qui: sono dati e impaginazione.

create type public.asset_kind as enum ('image', 'logo', 'portrait', 'font');
create type public.asset_scope as enum ('personal', 'shared');
create type public.graphic_format as enum ('quadrato', 'verticale', 'storia');
create type public.property_type as enum ('Appartamento', 'Villa', 'Casa indipendente', 'Attico', 'Locale commerciale', 'Altro');
create type public.contract_type as enum ('Vendita', 'Affitto');
create type public.draft_kind as enum ('listing', 'editorial');

-- ---------------------------------------------------------------------------
-- File (sostituisce assets + gallery_images). Il binario sta nello Storage.
-- Path: {org}/personal/{user}/{file} oppure {org}/shared/{file}
-- ---------------------------------------------------------------------------
create table public.assets (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations on delete cascade,
  owner_id uuid references auth.users on delete set null default auth.uid(),
  kind public.asset_kind not null,
  scope public.asset_scope not null default 'personal',
  name text not null check (char_length(name) between 1 and 160),
  mime text not null check (mime in ('image/png', 'image/jpeg', 'image/webp',
                                     'font/woff2', 'font/woff', 'font/ttf', 'font/otf')),
  bytes integer not null check (bytes > 0 and bytes <= 20971520),
  storage_path text not null unique,
  font_weight text check (font_weight in ('400', '700')),
  gallery_category text check (gallery_category in ('Interni', 'Esterni', 'Compravendita', 'Vita in casa', 'Territorio', 'Altro')),
  gallery_origin text check (gallery_origin in ('photo', 'ai')),
  published boolean not null default true,
  created_at timestamptz not null default now(),
  unique (organization_id, id),
  check ((kind = 'font') = (font_weight is not null)),
  check (split_part(storage_path, '/', 1) = organization_id::text),
  check (
    (scope = 'shared' and split_part(storage_path, '/', 2) = 'shared')
    or (scope = 'personal' and split_part(storage_path, '/', 2) = 'personal'
        and split_part(storage_path, '/', 3) = owner_id::text)
  )
);
create index assets_org_scope_idx on public.assets (organization_id, scope, kind);

-- ---------------------------------------------------------------------------
-- Template grafici. organization_id null = template globale del prodotto.
-- ---------------------------------------------------------------------------
create table public.templates (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid references public.organizations on delete cascade,
  slug text not null check (slug ~ '^[a-z0-9-]{1,60}$'),
  name text not null check (char_length(name) between 1 and 55),
  description text not null default '' check (char_length(description) <= 160),
  layout text not null default 'firma' check (layout in ('firma', 'fascia', 'classico')),
  paper text not null check (paper ~* '^#[0-9a-f]{6}$'),
  ink text not null check (ink ~* '^#[0-9a-f]{6}$'),
  accent text not null check (accent ~* '^#[0-9a-f]{6}$'),
  font_preset text check (font_preset in ('sans', 'serif', 'mono')),
  font_asset_id uuid references public.assets on delete set null,
  title_size smallint not null default 68 check (title_size between 50 and 74),
  published boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique nulls not distinct (organization_id, slug),
  check (font_preset is not null or font_asset_id is not null)
);
create trigger templates_touch before update on public.templates
  for each row execute function app.touch_updated_at();

-- ---------------------------------------------------------------------------
-- Immobili (prima erano copiati dentro ogni bozza come JSON).
-- ---------------------------------------------------------------------------
create table public.properties (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations on delete cascade,
  owner_id uuid not null references auth.users on delete cascade default auth.uid(),
  type public.property_type not null default 'Appartamento',
  contract public.contract_type not null default 'Vendita',
  title text not null default '' check (char_length(title) <= 80),
  city text not null default '' check (char_length(city) <= 90),
  area text not null default '' check (char_length(area) <= 110),
  sqm numeric(8, 2) check (sqm > 0),
  rooms smallint check (rooms between 0 and 99),
  bathrooms smallint check (bathrooms between 0 and 99),
  price numeric(12, 2) check (price >= 0),
  price_period text not null default '' check (char_length(price_period) <= 15),
  energy_class text not null default '' check (char_length(energy_class) <= 20),
  features text not null default '' check (char_length(features) <= 1800),
  reference text not null default '' check (char_length(reference) <= 50),
  source_url text check (char_length(source_url) <= 2000),
  archived boolean not null default false,
  revision integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (organization_id, id)
);
create index properties_owner_idx on public.properties (organization_id, owner_id, updated_at desc);
create trigger properties_revision before update on public.properties
  for each row execute function app.bump_revision();

create table public.property_photos (
  organization_id uuid not null,
  property_id uuid not null,
  asset_id uuid not null,
  position smallint not null default 0,
  primary key (property_id, asset_id),
  foreign key (organization_id, property_id) references public.properties (organization_id, id) on delete cascade,
  foreign key (organization_id, asset_id) references public.assets (organization_id, id) on delete cascade
);

-- ---------------------------------------------------------------------------
-- Bozze grafiche (sostituisce studio_drafts, editorial_drafts,
-- assistant_editorial_drafts). Lo stato dell'impaginazione resta in content.
-- ---------------------------------------------------------------------------
create table public.graphic_drafts (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations on delete cascade,
  owner_id uuid not null references auth.users on delete cascade default auth.uid(),
  kind public.draft_kind not null,
  property_id uuid,
  photo_asset_id uuid,
  template_id uuid references public.templates on delete set null,
  format public.graphic_format not null default 'verticale',
  title text not null default '' check (char_length(title) <= 90),
  content jsonb not null default '{}'::jsonb
    check (jsonb_typeof(content) = 'object' and pg_column_size(content) < 200000),
  created_by_assistant boolean not null default false,
  archived boolean not null default false,
  revision integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (organization_id, id),
  foreign key (organization_id, property_id)
    references public.properties (organization_id, id) on delete set null (property_id),
  foreign key (organization_id, photo_asset_id)
    references public.assets (organization_id, id) on delete set null (photo_asset_id)
);
create index graphic_drafts_owner_idx on public.graphic_drafts (organization_id, owner_id, archived, updated_at desc);
create trigger graphic_drafts_revision before update on public.graphic_drafts
  for each row execute function app.bump_revision();

-- ---------------------------------------------------------------------------
-- Bozze social: grafica + didascalia. Nessuna pubblicazione automatica.
-- ---------------------------------------------------------------------------
create table public.social_drafts (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations on delete cascade,
  owner_id uuid not null references auth.users on delete cascade default auth.uid(),
  graphic_draft_id uuid,
  image_asset_id uuid,
  caption text not null check (char_length(caption) between 1 and 2200),
  channels text[] not null default '{}'
    check (channels <@ array['instagram', 'facebook']::text[] and cardinality(channels) <= 2),
  format public.graphic_format not null,
  placement text check (placement in ('feed', 'story')),
  revision integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  foreign key (organization_id, graphic_draft_id)
    references public.graphic_drafts (organization_id, id) on delete set null (graphic_draft_id),
  foreign key (organization_id, image_asset_id)
    references public.assets (organization_id, id) on delete set null (image_asset_id)
);
create index social_drafts_owner_idx on public.social_drafts (organization_id, owner_id, updated_at desc);
create trigger social_drafts_revision before update on public.social_drafts
  for each row execute function app.bump_revision();

-- ---------------------------------------------------------------------------
-- RLS
-- ---------------------------------------------------------------------------
alter table public.assets enable row level security;
alter table public.templates enable row level security;
alter table public.properties enable row level security;
alter table public.property_photos enable row level security;
alter table public.graphic_drafts enable row level security;
alter table public.social_drafts enable row level security;

-- File: personali visibili al proprietario; condivisi pubblicati visibili a tutta l'agenzia.
create policy assets_select on public.assets for select to authenticated
  using (app.is_member(organization_id) and (
    owner_id = auth.uid()
    or (scope = 'shared' and published)
    or app.is_admin(organization_id)
  ));
create policy assets_insert on public.assets for insert to authenticated
  with check (app.is_member(organization_id) and (
    (scope = 'personal' and owner_id = auth.uid())
    or (scope = 'shared' and app.is_admin(organization_id))
  ));
create policy assets_update on public.assets for update to authenticated
  using ((scope = 'personal' and owner_id = auth.uid()) or app.is_admin(organization_id))
  with check ((scope = 'personal' and owner_id = auth.uid()) or app.is_admin(organization_id));
create policy assets_delete on public.assets for delete to authenticated
  using ((scope = 'personal' and owner_id = auth.uid()) or app.is_admin(organization_id));

-- Template: globali per tutti; quelli dell'agenzia li gestisce l'admin.
create policy templates_select on public.templates for select to authenticated
  using ((organization_id is null and published)
         or (app.is_member(organization_id) and (published or app.is_admin(organization_id))));
create policy templates_write on public.templates for all to authenticated
  using (organization_id is not null and app.is_admin(organization_id))
  with check (organization_id is not null and app.is_admin(organization_id));

-- Lavori personali: li vede e modifica il proprietario; l'admin li può leggere.
create policy properties_select on public.properties for select to authenticated
  using (owner_id = auth.uid() or app.is_admin(organization_id));
create policy properties_insert on public.properties for insert to authenticated
  with check (owner_id = auth.uid() and app.is_member(organization_id));
create policy properties_update on public.properties for update to authenticated
  using (owner_id = auth.uid()) with check (owner_id = auth.uid() and app.is_member(organization_id));
create policy properties_delete on public.properties for delete to authenticated
  using (owner_id = auth.uid());

create policy property_photos_all on public.property_photos for all to authenticated
  using (exists (select 1 from public.properties p where p.id = property_id and p.owner_id = auth.uid()))
  with check (exists (select 1 from public.properties p where p.id = property_id and p.owner_id = auth.uid()));

create policy graphic_drafts_select on public.graphic_drafts for select to authenticated
  using (owner_id = auth.uid() or app.is_admin(organization_id));
-- Il template deve essere globale o della stessa agenzia.
create or replace function app.template_usable(p_template uuid, p_org uuid)
returns boolean language sql stable security definer set search_path = '' as $$
  select p_template is null or exists (
    select 1 from public.templates t
    where t.id = p_template and (t.organization_id is null or t.organization_id = p_org)
  );
$$;
grant execute on function app.template_usable(uuid, uuid) to authenticated, service_role;

create policy graphic_drafts_insert on public.graphic_drafts for insert to authenticated
  with check (owner_id = auth.uid() and app.is_member(organization_id)
              and app.template_usable(template_id, organization_id));
create policy graphic_drafts_update on public.graphic_drafts for update to authenticated
  using (owner_id = auth.uid())
  with check (owner_id = auth.uid() and app.is_member(organization_id)
              and app.template_usable(template_id, organization_id));
create policy graphic_drafts_delete on public.graphic_drafts for delete to authenticated
  using (owner_id = auth.uid());

create policy social_drafts_select on public.social_drafts for select to authenticated
  using (owner_id = auth.uid() or app.is_admin(organization_id));
create policy social_drafts_insert on public.social_drafts for insert to authenticated
  with check (owner_id = auth.uid() and app.is_member(organization_id));
create policy social_drafts_update on public.social_drafts for update to authenticated
  using (owner_id = auth.uid()) with check (owner_id = auth.uid() and app.is_member(organization_id));
create policy social_drafts_delete on public.social_drafts for delete to authenticated
  using (owner_id = auth.uid());

-- Proprietario e agenzia di un lavoro non si spostano dopo la creazione.
revoke update on public.properties, public.graphic_drafts, public.social_drafts from authenticated;
grant update (type, contract, title, city, area, sqm, rooms, bathrooms, price, price_period,
              energy_class, features, reference, source_url, archived, revision)
  on public.properties to authenticated;
grant update (property_id, photo_asset_id, template_id, format, title, content, archived, revision)
  on public.graphic_drafts to authenticated;
grant update (graphic_draft_id, image_asset_id, caption, channels, format, placement, revision)
  on public.social_drafts to authenticated;
