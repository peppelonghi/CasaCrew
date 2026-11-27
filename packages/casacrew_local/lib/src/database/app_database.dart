import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../datasource/example_item_dao.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [ExampleItems], daos: [ExampleItemDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'casacrew_db',
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 1;
}
