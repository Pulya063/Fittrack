-- ============================================================
-- FitTrack — Core Schema (Phase 1: profiles, workouts, goals)
-- ============================================================
-- Design notes:
-- - auth.users is managed by Supabase Auth. We extend it via a
--   `profiles` table (1:1, PK = auth.users.id).
-- - Every user-owned table carries `user_id` + RLS so a user can
--   only ever touch their own rows. This is non-negotiable even
--   though we're solo right now — retrofitting RLS later on a
--   live app is painful and risky.
-- - Every syncable table has `updated_at` (server-set) and
--   `deleted_at` (soft delete) so the offline sync engine can do
--   last-write-wins reconciliation and propagate deletes without
--   ever hard-deleting rows out from under a client that hasn't
--   synced yet.
-- - `client_id` (uuid, generated on-device) lets the Flutter app
--   create a workout offline and give it a stable ID before it
--   has ever talked to the server — this is what the local drift
--   DB will key on, and is the row's primary key here too.
-- ============================================================

create extension if not exists "uuid-ossp";
create extension if not exists postgis;  -- for route geography later

-- ---------------------------------------------------------
-- profiles
-- ---------------------------------------------------------
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  avatar_url text,
  weight_kg numeric,                -- user's body weight for calorie calculations
  units text not null default 'metric' check (units in ('metric', 'imperial')),
  theme text not null default 'system' check (theme in ('light', 'dark', 'system')),
  language text not null default 'en',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "profiles_select_own" on public.profiles
  for select using (auth.uid() = id);
create policy "profiles_update_own" on public.profiles
  for update using (auth.uid() = id);
create policy "profiles_insert_own" on public.profiles
  for insert with check (auth.uid() = id);

-- Auto-create a profile row whenever a new auth user signs up.
create function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, split_part(new.email, '@', 1));
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- ---------------------------------------------------------
-- workout_types (lookup table, not user-owned)
-- ---------------------------------------------------------
-- Modeled as a table rather than a hardcoded enum so "Other" and
-- any future type additions don't require a migration + app release.
create table public.workout_types (
  id text primary key,            -- e.g. 'running', 'cycling'
  label text not null,            -- display label
  met_value numeric not null,     -- for calorie estimation
  supports_gps boolean not null default true,
  sort_order int not null default 0
);

insert into public.workout_types (id, label, met_value, supports_gps, sort_order) values
  ('walking',   'Walking',   3.5, true,  1),
  ('running',   'Running',   9.8, true,  2),
  ('cycling',   'Cycling',   7.5, true,  3),
  ('gym',       'Gym',       5.0, false, 4),
  ('swimming',  'Swimming',  8.0, false, 5),
  ('hiking',    'Hiking',    6.0, true,  6),
  ('yoga',      'Yoga',      2.5, false, 7),
  ('football',  'Football',  8.0, false, 8),
  ('basketball','Basketball',6.5, false, 9),
  ('tennis',    'Tennis',    7.0, false, 10),
  ('other',     'Other',     4.0, false, 11);

-- No RLS needed: public read-only reference data.
alter table public.workout_types enable row level security;
create policy "workout_types_read_all" on public.workout_types
  for select using (true);

-- ---------------------------------------------------------
-- workouts
-- ---------------------------------------------------------
create table public.workouts (
  id uuid primary key default uuid_generate_v4(),  -- == client_id, generated on-device
  user_id uuid not null references auth.users(id) on delete cascade,
  workout_type_id text not null references public.workout_types(id),

  name text,
  notes text,
  is_favorite boolean not null default false,

  status text not null default 'completed'
    check (status in ('in_progress', 'paused', 'completed', 'discarded')),

  started_at timestamptz not null,
  ended_at timestamptz,
  duration_seconds int,             -- denormalized for fast queries; excludes paused time

  distance_meters numeric,          -- null if no GPS (e.g. gym)
  calories numeric,
  avg_speed_mps numeric,
  avg_pace_seconds_per_km numeric,
  elevation_gain_meters numeric,

  has_route boolean not null default false,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index workouts_user_idx on public.workouts (user_id, started_at desc)
  where deleted_at is null;
create index workouts_user_type_idx on public.workouts (user_id, workout_type_id)
  where deleted_at is null;
create index workouts_sync_idx on public.workouts (user_id, updated_at);

alter table public.workouts enable row level security;

create policy "workouts_select_own" on public.workouts
  for select using (auth.uid() = user_id);
create policy "workouts_insert_own" on public.workouts
  for insert with check (auth.uid() = user_id);
create policy "workouts_update_own" on public.workouts
  for update using (auth.uid() = user_id);
create policy "workouts_delete_own" on public.workouts
  for delete using (auth.uid() = user_id);

create trigger workouts_set_updated_at
  before update on public.workouts
  for each row execute procedure public.set_updated_at();

-- ---------------------------------------------------------
-- route_points
-- ---------------------------------------------------------
-- Stored as individual rows rather than one big array/jsonb blob.
-- Why: lets us insert points incrementally during a live workout
-- (small, frequent writes that survive a crash) and query/paginate
-- a route without shipping the whole blob. PostGIS geography type
-- gives us free distance calculations server-side if ever needed.
create table public.route_points (
  id bigint generated always as identity primary key,
  workout_id uuid not null references public.workouts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,

  sequence_index int not null,      -- ordering within the route
  recorded_at timestamptz not null,
  location geography(point, 4326) not null,
  altitude_meters numeric,
  accuracy_meters numeric,
  speed_mps numeric,

  unique (workout_id, sequence_index)
);

create index route_points_workout_idx on public.route_points (workout_id, sequence_index);

alter table public.route_points enable row level security;

create policy "route_points_select_own" on public.route_points
  for select using (auth.uid() = user_id);
create policy "route_points_insert_own" on public.route_points
  for insert with check (auth.uid() = user_id);
create policy "route_points_delete_own" on public.route_points
  for delete using (auth.uid() = user_id);
-- No update policy: route points are immutable once written: only insert/delete.

-- ---------------------------------------------------------
-- workout_photos
-- ---------------------------------------------------------
create table public.workout_photos (
  id uuid primary key default uuid_generate_v4(),
  workout_id uuid not null references public.workouts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  storage_path text not null,       -- path within the Supabase Storage bucket
  sort_order int not null default 0,
  created_at timestamptz not null default now(),
  deleted_at timestamptz
);

alter table public.workout_photos enable row level security;

create policy "workout_photos_select_own" on public.workout_photos
  for select using (auth.uid() = user_id);
create policy "workout_photos_insert_own" on public.workout_photos
  for insert with check (auth.uid() = user_id);
create policy "workout_photos_delete_own" on public.workout_photos
  for delete using (auth.uid() = user_id);

-- ---------------------------------------------------------
-- goals
-- ---------------------------------------------------------
-- One active goal per (user, goal_type). History is kept (not
-- overwritten) so past goal periods remain visible in stats;
-- "active" goal per type is just the most recent row.
create table public.goals (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid not null references auth.users(id) on delete cascade,
  goal_type text not null
    check (goal_type in ('daily_steps', 'weekly_workouts', 'monthly_distance', 'monthly_calories', 'weight')),
  target_value numeric not null,
  effective_from date not null default current_date,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index goals_user_type_idx on public.goals (user_id, goal_type, effective_from desc);

alter table public.goals enable row level security;

create policy "goals_select_own" on public.goals
  for select using (auth.uid() = user_id);
create policy "goals_insert_own" on public.goals
  for insert with check (auth.uid() = user_id);
create policy "goals_update_own" on public.goals
  for update using (auth.uid() = user_id);
create policy "goals_delete_own" on public.goals
  for delete using (auth.uid() = user_id);

create trigger goals_set_updated_at
  before update on public.goals
  for each row execute procedure public.set_updated_at();

-- ---------------------------------------------------------
-- daily_step_counts
-- ---------------------------------------------------------
-- One row per user per day. Upserted continuously by the device's
-- step counter / accelerometer fallback. Kept separate from
-- workouts since step counting runs all day, independent of any
-- logged workout.
create table public.daily_step_counts (
  user_id uuid not null references auth.users(id) on delete cascade,
  day date not null,
  steps int not null default 0,
  source text not null default 'pedometer' check (source in ('pedometer', 'accelerometer', 'manual')),
  estimated_calories numeric,
  estimated_distance_meters numeric,
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);

alter table public.daily_step_counts enable row level security;

create policy "steps_select_own" on public.daily_step_counts
  for select using (auth.uid() = user_id);
create policy "steps_insert_own" on public.daily_step_counts
  for insert with check (auth.uid() = user_id);
create policy "steps_update_own" on public.daily_step_counts
  for update using (auth.uid() = user_id);

create trigger steps_set_updated_at
  before update on public.daily_step_counts
  for each row execute procedure public.set_updated_at();
