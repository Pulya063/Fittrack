// Web-only database connection.
// Uses an in-memory SQLite database powered by drift's built-in
// web support. Data is volatile (lost on reload), which is fine
// for feature testing (camera, GPS stub, AI coach, nutrition).
//
// NOTE: sqlite3_flutter_libs uses native FFI and cannot be
// included in web builds. This stub avoids that dependency.

import 'package:drift/drift.dart';
import 'package:drift/web.dart';

QueryExecutor openConnection() {
  // ignore: deprecated_member_use
  return WebDatabase('fittrack', logStatements: false);
}
