-- Ruoli con nomi più chiari: owner (titolare), manager (responsabile), agent (agente).
alter type public.member_role rename value 'admin' to 'manager';
alter type public.member_role rename value 'member' to 'agent';

-- Il corpo delle funzioni SQL non segue il rename: va riscritto.
create or replace function app.is_admin(org uuid)
returns boolean language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from public.memberships m
    where m.organization_id = org and m.user_id = auth.uid()
      and m.role in ('owner', 'manager')
  );
$$;
