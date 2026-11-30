import 'sync_meta.dart';

/// Riga locale sincronizzata col server: i campi che servono al sync, uguali
/// per ogni tabella.
///
/// L'entità tiene i suoi dati più un [SyncMeta]; i getter di comodo leggono da
/// lì. Si usa con `with`:
///
/// ```dart
/// final class SocialDraftEntity with SyncableEntity<SocialDraftEntity> {
///   const SocialDraftEntity({required this.id, ..., this.deletedAt, this.sync = const SyncMeta()});
///   @override final String id;
///   @override final String? deletedAt;
///   @override final SyncMeta sync;
///   @override SocialDraftEntity withSync(SyncMeta sync) => copyWith(sync: sync);
/// }
/// ```
abstract mixin class SyncableEntity<E extends SyncableEntity<E>> {
  String get id;

  /// Cancellata sul server: resta in tabella ma non si mostra.
  String? get deletedAt;

  /// I campi di sync di questa riga.
  SyncMeta get sync;

  /// La stessa riga con i campi di sync [sync]; i dati non cambiano.
  E withSync(SyncMeta sync);

  String? get updatedAt => sync.updatedAt;
  String? get updatedBy => sync.updatedBy;
  bool get pending => sync.pending;
  String? get syncBase => sync.base;
  String? get syncIssue => sync.issue;
  String? get syncIssueReason => sync.issueReason;
  String? get syncTheirs => sync.theirs;

  /// Riga con una modifica locale da non perdere: in attesa di invio o con un
  /// problema da risolvere. Lo scarico dal server non la tocca.
  bool get isProtected => pending || syncIssue != null;
}
