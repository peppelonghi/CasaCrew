import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/tables.dart';

part 'example_item_dao.g.dart';

@DriftAccessor(tables: [ExampleItems])
class ExampleItemDao extends DatabaseAccessor<AppDatabase>
    with _$ExampleItemDaoMixin {
  ExampleItemDao(super.db);

  Future<List<ExampleItem>> findAll() => select(exampleItems).get();

  Future<ExampleItem?> findById(String id) =>
      (select(exampleItems)..where((item) => item.id.equals(id)))
          .getSingleOrNull();

  Future<int> save(ExampleItemsCompanion item) =>
      into(exampleItems).insertOnConflictUpdate(item);
}
