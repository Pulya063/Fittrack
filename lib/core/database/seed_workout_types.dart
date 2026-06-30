import 'app_database.dart';

/// Workout types are reference data (per
/// `supabase/001_core_schema.sql`'s seed insert). Once the sync
/// engine exists, these should sync DOWN from Supabase so a
/// future server-side addition (e.g. a new sport) reaches existing
/// installs without an app update. Until that sync exists, we seed
/// the same rows locally so the app is usable standalone.
///
/// IMPORTANT: keep this list in sync with the `insert into
/// workout_types` statement in supabase/001_core_schema.sql. When
/// the sync engine lands, this seed function should be removed in
/// favor of syncing from the server.
const _seedWorkoutTypes = [
  ('walking', 'Walking', 3.5, true, 1),
  ('running', 'Running', 9.8, true, 2),
  ('cycling', 'Cycling', 7.5, true, 3),
  ('gym', 'Gym', 5.0, false, 4),
  ('swimming', 'Swimming', 8.0, false, 5),
  ('hiking', 'Hiking', 6.0, true, 6),
  ('yoga', 'Yoga', 2.5, false, 7),
  ('football', 'Football', 8.0, false, 8),
  ('basketball', 'Basketball', 6.5, false, 9),
  ('tennis', 'Tennis', 7.0, false, 10),
  ('other', 'Other', 4.0, false, 11),
];

Future<void> seedWorkoutTypesIfEmpty(AppDatabase db) async {
  final existing = await db.select(db.localWorkoutTypes).get();
  if (existing.isNotEmpty) return;

  await db.batch((batch) {
    batch.insertAll(
      db.localWorkoutTypes,
      _seedWorkoutTypes.map(
        (t) => LocalWorkoutType(
          id: t.$1,
          label: t.$2,
          metValue: t.$3,
          supportsGps: t.$4,
          sortOrder: t.$5,
        ),
      ),
    );
  });
}
