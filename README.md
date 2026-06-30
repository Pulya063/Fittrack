# FitTrack — Phase 1 Scaffold

## What's here
- `supabase/` — SQL migrations. Run `000_helpers.sql` then `001_core_schema.sql`
  in the Supabase SQL editor (in that order — `001` depends on a trigger
  function defined in `000`).
- `lib/core/` — app-wide singletons: drift database, Supabase client wiring,
  router, env config, one-time local seed (workout types reference data).
- `lib/features/auth/` — full vertical slice: domain interface, Supabase-backed
  repository, Riverpod providers, login screen. Sign up / sign in / sign out
  work end-to-end once configured below.
- `lib/features/workout/` — full vertical slice, offline-first: domain model,
  drift DAO + repository (writes local first, queues a sync entry), Riverpod
  providers, list screen (search, filter chips, swipe-to-delete,
  favorite/duplicate/edit menu), create/edit form. Mutations go through
  `workoutActionsProvider`, which nudges the sync engine after every write.
- `lib/core/sync/` — the sync engine. Generic push/pull loop
  (`sync_engine.dart`) driven by a registry of per-table `EntitySyncer`s
  (currently just `WorkoutEntitySyncer`), a connectivity-aware trigger
  (`sync_trigger.dart`: syncs on regaining connectivity, every 5 min while
  online as a backup, and shortly after local writes), and Riverpod wiring
  (`sync_providers.dart`). Conflict resolution is last-write-wins on the
  server's `updated_at` — see comments in `workout_entity_syncer.dart` for
  why the server clock (not the device clock) is authoritative.
- `lib/features/dashboard/` — the real dashboard: today's stats (calories,
  distance, workout count), this week's summary, recent workouts list, pull
  to refresh (triggers a manual sync), and the sync status banner. No
  steps/goals cards yet — see below for why. This is also where the sync
  trigger gets started, since it's the first screen reached only once a
  user is authenticated.
- `lib/features/stats/` — `domain/period_stats.dart` has the pure
  aggregation logic (today/this-week totals from a list of workouts,
  fully unit-testable with no database involved);
  `presentation/dashboard_providers.dart` wires that logic to the live
  workout stream so all dashboard numbers update together, reactively, off
  one underlying query.

## First-time setup on your machine

1. **Get the Flutter SDK** if you don't have it: https://docs.flutter.dev/get-started/install
2. **Create the Supabase project** (if not already done) at https://supabase.com,
   then run the two SQL files in `supabase/` via the SQL editor, in numeric order.
3. **Drop this `lib/` and `pubspec.yaml` into a fresh Flutter project**:
   ```
   flutter create fittrack
   cd fittrack
   # replace the generated lib/ and pubspec.yaml with the ones from this scaffold
   ```
4. **Install dependencies**:
   ```
   flutter pub get
   ```
5. **Generate drift's code** (the `app_database.g.dart` referenced by
   `part 'app_database.g.dart';` doesn't exist until you run this):
   ```
   dart run build_runner build --delete-conflicting-outputs
   ```
6. **Run with your Supabase credentials** (find these in your Supabase project
   settings → API):
   ```
   flutter run \
     --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
     --dart-define=SUPABASE_ANON_KEY=YOUR_ANON_KEY
   ```

   Tip: rather than retyping this every time, add it to your IDE's run
   configuration (VS Code: `.vscode/launch.json` → `"toolArgs"`, Android
   Studio: Run Configuration → Additional run args).

## Known stubs / things intentionally not built yet
- **Dashboard has no steps or goal-progress cards.** Steps and Goals aren't
  built yet, and showing fake/placeholder numbers for them would be worse
  than not showing them at all — this was a deliberate decision, not an
  oversight. Add those cards back when their features land (see roadmap).
- **Account deletion** (`SupabaseAuthRepository.deleteAccount`) throws
  `UnimplementedError`. The anon key can't delete an `auth.users` row — this
  needs a Supabase Edge Function called with the user's own JWT. Flagging
  this now so it doesn't get missed before a real release.
- **Password reset UI** — the repository method exists
  (`sendPasswordResetEmail`) but there's no screen for it yet. Spec marks
  this "future-ready architecture," which this satisfies.
- **Only workouts sync so far.** The sync engine is generic (add an
  `EntitySyncer` per table — see `core/sync/entity_syncer.dart`'s doc
  comment), but goals, route points, and photos don't have one registered
  yet. They'll need one each as those features get built.
- **Pull cursor isn't persisted.** `SyncEngine` keeps each table's "synced up
  to this timestamp" cursor in memory only, so a cold app restart re-pulls
  all of the user's workouts from Supabase rather than resuming from where
  it left off. Correct, but wasteful on a large history — worth persisting
  to drift once that becomes noticeable.
- **Workout types are seeded locally**, not synced from the server
  (`lib/core/database/seed_workout_types.dart`). The seed list is hand-kept
  in sync with `supabase/001_core_schema.sql`'s insert statement.
- **No background sync.** The trigger only runs while the app is in the
  foreground (a Dart `Timer` plus a connectivity listener, both tied to the
  app process). True background sync needs platform background task APIs
  (e.g. `workmanager` on Android, BGTaskScheduler on iOS) — bigger lift,
  deferred. Also note: Android stops delivering connectivity-change events
  to backgrounded apps since Android 8 — the periodic timer is the
  intentional backstop for that, not a redundant afterthought.
- **GPS / live tracking, photos, calorie precision** — `createWorkout`
  estimates calories using a MET formula with an assumed 70kg body weight
  (no profile feature yet to supply the real value). Distance is currently
  manual entry only; no GPS route recording yet (Phase 2).

## Full remaining roadmap

Everything below is **not yet built**. Roughly in build order; later items
depend on earlier ones in ways noted inline.

### Phase 1 — remaining core (mobile-app fundamentals)
- [ ] **Profile editing, change password, delete account, user settings UI**
      — `profiles` table and the auth repository methods already exist;
      this is the missing UI layer plus the account-deletion Edge Function.
- [ ] **Steps feature** — pedometer + accelerometer fallback, daily/weekly/
      monthly aggregation (mirrors the `stats` pattern already built for
      workouts), manual correction. Needs its own `EntitySyncer` for
      `daily_step_counts` (table already exists in both schemas).
- [ ] **Goals feature** — daily steps / weekly workouts / monthly distance /
      monthly calories / weight goals, progress bars, "goal achieved"
      notification trigger. `goals` table exists; needs domain model,
      repository, `EntitySyncer`, and UI. Dashboard's progress-bar card
      gets added back once this lands.
- [ ] **Notifications** — local notifications (`flutter_local_notifications`
      is already in pubspec.yaml, unused so far): daily reminder, workout
      reminder, goal achieved, weekly/monthly report, sync completed.
      Depends on Goals (for "goal achieved") existing first.
- [ ] **Search & filtering polish** — workout list already supports search/
      type/favorites filters; spec also calls for sort by
      date/calories/duration/distance and date-range filters (today/week/
      month/year) — mostly additive UI on the existing `WorkoutListFilter`.
- [ ] **Camera integration** — profile photo, workout photos, gallery
      picker, compression before upload. `workout_photos` table and local
      drift mirror exist; needs the capture/picker UI, local file storage,
      and an `EntitySyncer` that uploads to Supabase Storage (not just a
      Postgres table — this syncer is meaningfully different from the
      workout one).
- [ ] **Export** — PDF reports and CSV exports of workouts/stats.
      `pdf` and `csv` packages already in pubspec.yaml, unused so far.

### Phase 2 — live tracking
- [ ] **GPS route recording** — foreground tracking first (background
      location is its own platform-specific effort, see below). Writes to
      `route_points` incrementally during a workout, not as one big blob at
      the end — survives an app crash mid-workout.
- [ ] **Live workout screen** — start/pause/resume/finish, elapsed time,
      live distance/pace/speed, current location on map.
- [ ] **Maps** — current location, route polyline, start/finish markers,
      via `google_maps_flutter` (already in pubspec.yaml).
- [ ] **Route point sync** — batched upload (every 20-30 points or on
      pause/finish, not per-point — see the design note already in
      `supabase/001_core_schema.sql`), plus pull for viewing a past route
      recorded on another device.
- [ ] **Background GPS tracking** — letting a workout keep recording while
      the app is backgrounded. Platform-specific (Android foreground
      service + location permission flow; iOS background location mode).

### Phase 3 — stats, charts, polish
- [ ] **Full statistics** (daily/weekly/monthly/yearly/lifetime: most active
      day, most popular workout, longest workout/route, averages) — richer
      version of the `PeriodStats` pattern already built; this is where
      that pattern pays off, since the aggregation function shape stays
      the same and just needs more inputs and a longer time window.
- [ ] **Interactive charts** (`fl_chart`, already in pubspec.yaml) — daily/
      weekly steps, calories, distance, workout distribution, goal
      progress, monthly/yearly activity, filterable by date/week/month/year.
- [ ] **Multimedia** — voice notes (optional per spec), workout photo
      gallery view.
- [ ] **Error handling pass** — the spec calls out explicit handling for "no
      internet / GPS unavailable / camera unavailable / permission denied /
      API unavailable / sync failure / invalid auth." Some of this exists
      implicitly (sync engine already retries and surfaces a status
      banner); this phase is about making every one of those cases an
      intentional, tested UI state rather than an unhandled exception.
- [ ] **Performance pass** — startup time, lazy loading on long lists,
      battery-efficient sensor polling, optimized queries. Better done once
      there's enough real data (and a real device) to profile against,
      rather than guessed at upfront.

### Explicitly deferred (per the spec's own "Future Extensions" section)
Not part of this build plan at all unless priorities change: Google Fit /
Apple Health integration, smartwatch sync, AI recommendations/insights,
friends/challenges/leaderboards, QR sharing, social feed, coach mode,
nutrition/water/sleep tracking, barcode scanner.
