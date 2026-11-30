// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'draft_dao.dart';

// ignore_for_file: type=lint
mixin _$DraftDaoMixin on DatabaseAccessor<AppDatabase> {
  $DraftTableTable get draftTable => attachedDatabase.draftTable;
  DraftDaoManager get managers => DraftDaoManager(this);
}

class DraftDaoManager {
  final _$DraftDaoMixin _db;
  DraftDaoManager(this._db);
  $$DraftTableTableTableManager get draftTable =>
      $$DraftTableTableTableManager(_db.attachedDatabase, _db.draftTable);
}
