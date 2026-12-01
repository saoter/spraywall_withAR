-- 0006: Explicit API permissions.
-- Row-level security policies still determine which
-- rows each user can access or modify.

grant usage on schema public to anon, authenticated;

-- Public read access
grant select on public.routes to anon, authenticated;
grant select on public.ascents to anon, authenticated;
grant select on public.walls to anon, authenticated;
grant select on public.routes_with_stats to anon, authenticated;

-- Route creation
grant insert on public.routes to anon, authenticated;

-- Route management
grant update, delete on public.routes to authenticated;

-- Ascent management
grant insert, update, delete on public.ascents to authenticated;

-- Wall management
grant insert on public.walls to authenticated;

-- Sequences
grant usage on sequence public.routes_id_seq to anon, authenticated;
grant usage on sequence public.ascents_id_seq to authenticated;
grant usage on sequence public.walls_id_seq to authenticated;

-- Backups remain accessible only through database administration
revoke all on public.route_backups from anon, authenticated;