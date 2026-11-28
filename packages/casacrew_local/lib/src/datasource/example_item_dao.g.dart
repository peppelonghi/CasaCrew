// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'example_item_dao.dart';

// ignore_for_file: type=lint
mixin _$ExampleItemDaoMixin on DatabaseAccessor<AppDatabase> {
  $ExampleItemsTable get exampleItems => attachedDatabase.exampleItems;
  ExampleItemDaoManager get managers => ExampleItemDaoManager(this);
}

class ExampleItemDaoManager {
  final _$ExampleItemDaoMixin _db;
  ExampleItemDaoManager(this._db);
  $$ExampleItemsTableTableManager get exampleItems =>
      $$ExampleItemsTableTableManager(_db.attachedDatabase, _db.exampleItems);
}
