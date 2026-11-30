import 'package:rxdart/rxdart.dart';

import '../database/app_database.dart';
import '../database/user_database.dart';
import 'sync_local_data_source.dart';
import 'syncable_entity.dart';

/// Una tabella sincronizzata nel database dell'utente collegato: a ogni
/// chiamata usa il database aperto adesso, e [watchAll] passa da solo al
/// nuovo utente (elenco vuoto quando non c'è nessuno).
///
/// ```dart
/// UserScopedLocalDataSource(userDatabase, (db) => db.draftDao)
/// ```
class UserScopedLocalDataSource<E extends SyncableEntity<E>> implements SyncLocalDataSource<E> {
  UserScopedLocalDataSource(this._database, this._table);

  final UserDatabase _database;
  final SyncLocalDataSource<E> Function(AppDatabase database) _table;

  SyncLocalDataSource<E> get _current => _table(_database.current);

  @override
  Stream<List<E>> watchAll() =>
      _database.watch().switchMap((db) => db == null ? Stream.value(<E>[]) : _table(db).watchAll());

  @override
  Future<List<E>> findAll(Iterable<String> ids) async => _current.findAll(ids);

  @override
  Future<void> save(E row) async => _current.save(row);

  @override
  Future<List<E>> pending() async => _database.currentOrNull == null ? <E>[] : _current.pending();

  @override
  Future<void> markSynced(String id, {String? updatedAt, String? base}) async =>
      _current.markSynced(id, updatedAt: updatedAt, base: base);

  @override
  Future<void> remove(String id) async => _current.remove(id);

  @override
  Future<void> mirrorRemote(List<E> rows) async => _current.mirrorRemote(rows);
}
