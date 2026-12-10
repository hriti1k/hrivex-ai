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
