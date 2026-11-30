import 'package:synchronized/synchronized.dart';

import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'sync_field.dart';
import 'sync_issues.dart';
import 'sync_mapper.dart';
import 'three_way_merge.dart';

/// Sync local-first di una tabella, uguale per tutte: la UI legge solo il
/// locale; ogni salvataggio va in locale come `pending` e parte subito se c'è
/// rete; [refresh] invia ciò che è in attesa e poi scarica tutto.
///
/// La modifica dell'utente non si perde mai: su conflitto si uniscono i campi
/// (confronto a tre) e si reinvia; se lo stesso campo è cambiato da entrambi,
/// o il server rifiuta, la riga resta com'è con il problema segnato e si lancia
/// [SyncIssuesException] (i repository la traducono con [syncIssuesMessage]).
class LocalFirstSync<E extends SyncableEntity<E>, R extends RemoteRow> {
  LocalFirstSync(this._local, this._remote, this._mapper, {Comparator<E>? pendingOrder})
      : _pendingOrder = pendingOrder;

  static const _maxMerges = 3;

  final SyncLocalDataSource<E> _local;
  final SyncRemoteDataSource<R> _remote;
  final SyncMapper<E, R> _mapper;
  final Comparator<E>? _pendingOrder;
  final _writes = Lock();

  /// Le righe da mostrare (senza le cancellate): l'unica lettura che serve
  /// alla UI.
  Stream<List<E>> watchAll() => _local.watchAll();

  /// La riga locale con questo [id], cancellate escluse; `null` se non c'è.
  Future<E?> find(String id) async {
    final rows = await _local.findAll([id]);
    return rows.isEmpty ? null : rows.first;
  }

  Future<List<E>> findAll(Iterable<String> ids) => _local.findAll(ids);

  /// Salva [row] in locale come da inviare, sulla versione e sulla base già
  /// note per quell'id, e prova subito. Senza rete riesce lo stesso: la riga
  /// resta `pending`. Un problema precedente si azzera: modificare la riga è
  /// il modo di correggerla.
  Future<void> save(E row) => update(row.id, (_) => row);

  Future<void> update(String id, E Function(E? known) transform) => _writes.synchronized(() async {
        final known = await find(id);
        final row = transform(known);
        await _local.save(row.withSync(SyncMeta(
          updatedAt: known?.updatedAt,
          pending: true,
          base: known?.syncBase,
          updatedBy: known?.updatedBy,
        )));
        final SyncResult result;
        try {
          result = await _sync();
        } on Exception {
          return; // senza rete o server giù: la riga resta `pending`
        }
        result.throwIfNotClean();
      });

  /// Invia le righe in attesa, poi scarica e allinea. Conflitti e rifiuti
  /// nuovi arrivano in [SyncIssuesException]; un guasto (rete, accesso) arriva
  /// com'è.
  Future<void> refresh() => _writes.synchronized(() async => (await _sync()).throwIfNotClean());

  Future<SyncResult> _sync() async {
    final result = await _pushPending();
    final rows = await _remote.fetchAll();
    await _local.mirrorRemote(rows.map(_downloaded).toList());
    return result;
  }

  /// Invia le righe `pending` una per una; un errore di rete interrompe
  /// l'invio e le altre restano `pending`.
  Future<SyncResult> _pushPending() async {
    final conflicts = <String>[];
    final rejections = <Rejection>[];
    final pending = [...await _local.pending()];
    final order = _pendingOrder;
    if (order != null) pending.sort(order);
    for (final row in pending) {
      switch (await _push(row)) {
        case SaveConflict():
          conflicts.add(_mapper.label(row));
        case SaveRejected(:final reason):
          rejections.add(Rejection(_mapper.label(row), reason));
        case SavedRow() || null:
          break;
      }
    }
    return SyncResult(conflicts: conflicts, rejections: rejections);
  }

  /// Invia [row]; su conflitto la unisce alla versione del server e la
  /// reinvia, al massimo [_maxMerges] volte. Restituisce l'ultimo esito, già
  /// scritto in locale, o `null` se la riga è rimasta `pending` (server che
  /// cambia di continuo: riprova al prossimo refresh).
  Future<SaveResult<R>?> _push(E row) async {
    var current = row;
    for (var attempt = 0; attempt < _maxMerges; attempt++) {
      final result = await _remote.save(_mapper.toRemote(current), expectedUpdatedAt: current.updatedAt);
      switch (result) {
        case SavedRow(row: final remoteRow):
          final saved = _downloaded(remoteRow);
          await _local.markSynced(current.id, updatedAt: saved.updatedAt, base: saved.syncBase);
          return result;
        case SaveRejected(:final reason):
          await _local.save(current.withSync(current.sync.copyWith(
            pending: false,
            issue: SyncIssueCode.rejected,
            issueReason: reason,
          )));
          return result;
        case SaveConflict():
          final merged = await _mergeWithServer(current);
          if (merged == null) return result;
          current = merged;
      }
    }
    return null;
  }

  /// Confronto a tre tra la base di [row], [row] e la versione attuale del
  /// server. Senza veri conflitti salva in locale la riga unita, `pending`
  /// sulla nuova versione, e la restituisce per il reinvio. Altrimenti segna
  /// [row] in conflitto con la versione del server in `syncTheirs` (`null` se
  /// lì è stata cancellata davvero) e restituisce `null`: i dati restano
  /// quelli scritti dall'utente.
  Future<E?> _mergeWithServer(E row) async {
    final remote = await _remote.fetch(row.id);
    final server = remote == null ? null : _downloaded(remote);
    if (server != null) {
      final merge = threeWayMerge(_mapper.fields, row.syncBase, mine: row, theirs: server);
      if (merge case Merged(row: final mergedRow)) {
        final merged = mergedRow.withSync(SyncMeta(
          updatedAt: server.updatedAt,
          pending: true,
          base: server.syncBase,
          updatedBy: row.updatedBy,
        ));
        await _local.save(merged);
        return merged;
      }
    }
    await _local.save(row.withSync(row.sync.copyWith(
      pending: false,
      issue: SyncIssueCode.conflict,
      theirs: server?.syncBase,
    )));
    return null;
  }

  /// Riga del server → riga locale allineata, con la propria copia in
  /// `syncBase`.
  E _downloaded(R remote) {
    final row = _mapper.toEntity(remote);
    return row.withSync(row.sync.copyWith(base: syncFieldsToJson(_mapper.fields, row)));
  }
}
