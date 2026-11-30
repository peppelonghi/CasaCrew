import 'dart:async';

import 'sync_local_data_source.dart';
import 'sync_meta.dart';
import 'syncable_entity.dart';

/// Sorgente locale in memoria (parte vuota): per i test e per i target senza
/// database. Stesso comportamento che deve avere l'implementazione Drift.
class InMemorySyncLocalDataSource<E extends SyncableEntity<E>> implements SyncLocalDataSource<E> {
  InMemorySyncLocalDataSource(this._order);

  final Comparator<E> _order;
  final _changes = StreamController<void>.broadcast();
  Map<String, E> _rows = {};

  List<E> _visible(Iterable<E> rows) => rows.where((r) => r.deletedAt == null).toList()..sort(_order);

  void _set(Map<String, E> rows) {
    _rows = rows;
    _changes.add(null);
  }

  @override
  Stream<List<E>> watchAll() async* {
    yield _visible(_rows.values);
    yield* _changes.stream.map((_) => _visible(_rows.values));
  }

  @override
  Future<List<E>> findAll(Iterable<String> ids) async =>
      _visible(ids.map((id) => _rows[id]).whereType<E>());

  @override
  Future<void> save(E row) async => _set({..._rows, row.id: row});

  @override
  Future<List<E>> pending() async => _rows.values.where((r) => r.pending).toList();

  @override
  Future<void> markSynced(String id, {String? updatedAt, String? base}) async {
    final row = _rows[id];
    if (row == null) return;
    _set({
      ..._rows,
      id: row.withSync(SyncMeta(updatedAt: updatedAt, base: base, updatedBy: row.updatedBy)),
    });
  }

  @override
  Future<void> remove(String id) async => _set({..._rows}..remove(id));

  @override
  Future<void> mirrorRemote(List<E> rows) async {
    final merged = {
      ..._rows,
      for (final row in rows)
        if (_rows[row.id]?.isProtected != true) row.id: row,
    };
    if (rows.isEmpty) {
      _set(merged);
      return;
    }
    final incoming = {for (final row in rows) row.id};
    _set({
      for (final entry in merged.entries)
        if (entry.value.isProtected || incoming.contains(entry.key)) entry.key: entry.value,
    });
  }
}
