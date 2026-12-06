import 'package:drift/drift.dart';

/// Web: o app é só online.
bool localOfflineSupported() => false;

/// Web: sem banco local (o web é só online no MVP).
Future<QueryExecutor?> openLocalExecutor() async => null;

/// Web: nada a apagar.
Future<void> destroyLocalDatabase() async {}
