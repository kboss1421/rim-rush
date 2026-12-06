-- Rim Rush server setup. Paste all of this into Supabase: SQL Editor > New query > Run.

-- Public player card: name, overall and ranked record. Everyone can read it (for the leaderboard).
create table if not exists public.profiles (
  id uuid primary key references auth.users on delete cascade,
  name text not null default 'Player' check (char_length(name) <= 10),
  ovr int not null default 60 check (ovr between 60 and 99),
  rating int not null default 1000,
  best_rating int not null default 1000,
  wins int not null default 0,
  losses int not null default 0,
  updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
drop policy if exists "profiles are public" on public.profiles;
create policy "profiles are public" on public.profiles for select using (true);
drop policy if exists "create own profile" on public.profiles;
create policy "create own profile" on public.profiles for insert to authenticated with check (auth.uid() = id);
drop policy if exists "edit own profile" on public.profiles;
create policy "edit own profile" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
-- Players may only set their name and overall. Rating, wins and losses change only through report_result below.
revoke insert, update on public.profiles from anon, authenticated;
grant insert (id, name, ovr) on public.profiles to authenticated;
grant update (name, ovr, updated_at) on public.profiles to authenticated;

-- Private cloud save: gear, stats and upgrades. Only the owner can read or write it.
create table if not exists public.saves (
  id uuid primary key references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.saves enable row level security;
drop policy if exists "own save" on public.saves;
create policy "own save" on public.saves for all to authenticated using (auth.uid() = id) with check (auth.uid() = id);

-- Ranked results. Both players' games report the winner; the rating only changes when the two reports agree.
create table if not exists public.matches (
  id text primary key,
  a uuid not null,
  b uuid not null,
  rep_a uuid,
  rep_b uuid,
  applied boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.matches enable row level security;

create or replace function public.report_result(p_match text, p_opp uuid, p_winner uuid)
returns void language plpgsql security definer set search_path = public as $$
declare
  me uuid := auth.uid();
  lo uuid; hi uuid; m public.matches%rowtype;
  ra int; rb int; ea float8; delta int; a_won boolean;
begin
  if me is null or p_opp is null or me = p_opp then raise exception 'bad players'; end if;
  if p_winner is distinct from me and p_winner is distinct from p_opp then raise exception 'bad winner'; end if;
  if p_match is null or length(p_match) > 40 then raise exception 'bad match id'; end if;
  lo := least(me, p_opp); hi := greatest(me, p_opp);
  insert into public.matches (id, a, b) values (p_match, lo, hi) on conflict (id) do nothing;
  select * into m from public.matches where id = p_match for update;
  if m.a <> lo or m.b <> hi or m.applied then return; end if;
  if me = m.a then m.rep_a := p_winner; else m.rep_b := p_winner; end if;
  update public.matches set rep_a = m.rep_a, rep_b = m.rep_b where id = p_match;
  if m.rep_a is not null and m.rep_a = m.rep_b then
    select rating into ra from public.profiles where id = m.a for update;
    select rating into rb from public.profiles where id = m.b for update;
    if ra is null or rb is null then return; end if;
    a_won := (m.rep_a = m.a);
    ea := 1.0 / (1.0 + power(10.0, (rb - ra) / 400.0));
    delta := round(32 * ((case when a_won then 1 else 0 end) - ea));
    update public.profiles set rating = rating + delta, best_rating = greatest(best_rating, rating + delta),
      wins = wins + (case when a_won then 1 else 0 end), losses = losses + (case when a_won then 0 else 1 end) where id = m.a;
    update public.profiles set rating = rating - delta, best_rating = greatest(best_rating, rating - delta),
      wins = wins + (case when a_won then 0 else 1 end), losses = losses + (case when a_won then 1 else 0 end) where id = m.b;
    update public.matches set applied = true where id = p_match;
  end if;
end $$;
revoke all on function public.report_result(text, uuid, uuid) from public, anon;
grant execute on function public.report_result(text, uuid, uuid) to authenticated;
