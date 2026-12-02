// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signature_dao.dart';

// ignore_for_file: type=lint
mixin _$SignatureDaoMixin on DatabaseAccessor<AppDatabase> {
  $SignatureTableTable get signatureTable => attachedDatabase.signatureTable;
  SignatureDaoManager get managers => SignatureDaoManager(this);
}

class SignatureDaoManager {
  final _$SignatureDaoMixin _db;
  SignatureDaoManager(this._db);
  $$SignatureTableTableTableManager get signatureTable =>
      $$SignatureTableTableTableManager(
        _db.attachedDatabase,
        _db.signatureTable,
      );
}
