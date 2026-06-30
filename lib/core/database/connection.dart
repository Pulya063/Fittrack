// Conditional import: on web → connection_web.dart (drift WebDatabase),
// on native → connection_native.dart (sqlite3 FFI NativeDatabase).
export 'connection_native.dart'
    if (dart.library.html) 'connection_web.dart';
