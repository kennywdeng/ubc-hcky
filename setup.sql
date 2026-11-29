-- =====================================================================
-- UBC Hockey player site: one-time database setup
-- Supabase → SQL Editor → New query → paste this whole file → Run.
-- Safe to run more than once.
-- =====================================================================
--
-- Team averages (by position) that players are allowed to see.
--
-- Players can only read their OWN stats (your row-level security already
-- does this). This function gives them the AVERAGE of UBC forwards or
-- defence for each game, so they can compare themselves without seeing
-- any teammate's individual numbers. Groups with fewer than 3 players
-- are left out so no one can be singled out.

create or replace function public.team_position_averages()
returns table (
  game_id bigint,
  "position" text,
  players int,
  ff_pct numeric,
  hdff_pct numeric,
  shots numeric,
  shot_assists numeric,
  hits_given numeric,
  takeaway_diff numeric,
  controlled_entry_pct numeric,
  controlled_exit_pct numeric,
  fo_pct numeric,
  pass_breakup_pct numeric,
  o_zone_pass_pct numeric,
  toi_minutes numeric
)
language sql
stable
security definer
set search_path = public
as $$
  select s.game_id,
         s."position",
         count(*)::int,
         round(avg(s.ff_pct), 1),
         round(avg(s.hdff_pct), 1),
         round(avg(s.shots), 2),
         round(avg(s.shot_assists), 2),
         round(avg(s.hits_given), 2),
         round(avg(s.takeaway_diff), 2),
         round(avg(s.controlled_entry_pct), 1),
         round(avg(s.controlled_exit_pct), 1),
         round(avg(s.fo_pct), 1),
         round(avg(s.pass_breakup_pct), 1),
         round(avg(s.o_zone_pass_pct), 1),
         round(avg(s.toi_minutes), 1)
    from public.v_player_game_summary s
   where s."position" in ('F', 'D')
   group by s.game_id, s."position"
  having count(*) >= 3
$$;

revoke execute on function public.team_position_averages() from public, anon;
grant  execute on function public.team_position_averages() to authenticated;
