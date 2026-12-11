-- Run in Supabase SQL Editor. Only the server service role can take quota.
create table if not exists public.hrivex_daily_quota (
  day date primary key,
  used integer not null check (used >= 0)
);
alter table public.hrivex_daily_quota enable row level security;
revoke all on table public.hrivex_daily_quota from anon, authenticated;
create or replace function public.hrivex_take_quota(p_limit integer)
returns boolean language plpgsql security definer set search_path = '' as $$
declare n integer;
begin
  if p_limit is null or p_limit < 1 or p_limit > 1000 then return false; end if;
  insert into public.hrivex_daily_quota as q(day,used)
  values ((now() at time zone 'UTC')::date,1)
  on conflict (day) do update set used=q.used+1 where q.used<p_limit
  returning used into n;
  return n is not null;
end;
$$;
revoke all on function public.hrivex_take_quota(integer) from public, anon, authenticated;
grant execute on function public.hrivex_take_quota(integer) to service_role;

-- v3.6 account workspace
create table if not exists public.hrivex_workspace (user_id uuid primary key references auth.users(id) on delete cascade, data jsonb not null);
alter table public.hrivex_workspace enable row level security;
revoke all on public.hrivex_workspace from anon, authenticated;
grant select on public.hrivex_workspace to service_role;
grant select on public.hrivex_daily_quota to service_role;
create or replace function public.hrivex_save_workspace(p_user uuid,p_data jsonb) returns void language sql security definer set search_path = '' as $$
 insert into public.hrivex_workspace(user_id,data) values(p_user,p_data) on conflict(user_id) do update set data=excluded.data;
$$;
revoke all on function public.hrivex_save_workspace(uuid,jsonb) from public,anon,authenticated;
grant execute on function public.hrivex_save_workspace(uuid,jsonb) to service_role;
