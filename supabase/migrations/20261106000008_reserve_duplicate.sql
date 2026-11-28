create or replace function public.reserve_ai_usage(
  p_org uuid, p_user uuid, p_kind public.ai_usage_kind, p_estimate bigint, p_request uuid)
returns uuid language plpgsql security definer set search_path = '' as $$
declare
  v_period date := app.current_period();
  v_budget bigint;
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
