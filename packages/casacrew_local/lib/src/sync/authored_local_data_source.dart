import 'sync_local_data_source.dart';
import 'syncable_entity.dart';

/// Firma le modifiche locali: quando si salva una riga in attesa (`pending`)
/// ci scrive chi sta salvando, così "ultima modifica" è già giusta prima
/// dell'invio. Il server riscrive comunque quella vera (`updated_by`).
/// Tutto il resto passa al data source vero: il sync e i repository non sanno
/// nulla di utenti.
class AuthoredLocalDataSource<E extends SyncableEntity<E>> implements SyncLocalDataSource<E> {
  AuthoredLocalDataSource(this._delegate, {required Future<String?> Function() author}) : _author = author;

  final SyncLocalDataSource<E> _delegate;

  /// Chi è entrato (es. l'email); `null` senza sessione: la riga tiene
  /// l'autore che ha già.
  final Future<String?> Function() _author;

  @override
  Future<void> save(E row) async {
    if (!row.pending) return _delegate.save(row);
    final author = await _author() ?? row.updatedBy;
    return _delegate.save(row.withSync(row.sync.copyWith(updatedBy: author)));
  }

  @override
  Stream<List<E>> watchAll() => _delegate.watchAll();

  @override
  Future<List<E>> findAll(Iterable<String> ids) => _delegate.findAll(ids);

  @override
  Future<List<E>> pending() => _delegate.pending();

  @override
  Future<void> markSynced(String id, {String? updatedAt, String? base}) =>
      _delegate.markSynced(id, updatedAt: updatedAt, base: base);

  @override
  Future<void> remove(String id) => _delegate.remove(id);

  @override
  Future<void> mirrorRemote(List<E> rows) => _delegate.mirrorRemote(rows);
}
