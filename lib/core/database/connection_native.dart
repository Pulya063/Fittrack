// Native (mobile/desktop) connection — uses sqlite3 FFI via NativeDatabase.
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Opens the on-device SQLite file backing [AppDatabase].
///
/// Kept as a standalone function (rather than inline in
/// AppDatabase) so tests can swap in an in-memory connection
/// via `NativeDatabase.memory()` without touching app code.
QueryExecutor openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'fittrack.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
