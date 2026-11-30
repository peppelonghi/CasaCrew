/// I campi di sync di una riga, insieme: si cambiano con
/// [SyncableEntity.withSync] senza toccare i dati.
final class SyncMeta {
  const SyncMeta({
    this.updatedAt,
    this.pending = false,
    this.base,
    this.issue,
    this.issueReason,
    this.theirs,
    this.updatedBy,
  });

  /// Ultima versione del server (testo ISO di `updated_at`); `null` finché la
  /// riga non è mai stata sincronizzata.
  final String? updatedAt;

  /// Modificata in locale e da inviare al server.
  final bool pending;

  /// L'ultima versione nota del server, campi in JSON: la base del confronto a
  /// tre in caso di conflitto.
  final String? base;

  /// Problema da far risolvere all'utente: `null`, [SyncIssueCode.conflict] o
  /// [SyncIssueCode.rejected]. Una riga con un problema non si invia e lo
  /// scarico non la tocca.
  final String? issue;

  /// Per `Rejected`: la regola violata, es. `social_draft_limit`.
  final String? issueReason;

  /// Per `Conflict`: la versione del server in JSON, da mostrare accanto a
  /// quella locale.
  final String? theirs;

  /// Chi ha fatto l'ultimo aggiornamento: lo scrive il server; in locale,
  /// finché non è inviata, è chi ha salvato.
  final String? updatedBy;

  /// Copia con i campi indicati. Per azzerare un campo nullable passa `null`
  /// esplicitamente.
  SyncMeta copyWith({
    Object? updatedAt = _unset,
    bool? pending,
    Object? base = _unset,
    Object? issue = _unset,
    Object? issueReason = _unset,
    Object? theirs = _unset,
    Object? updatedBy = _unset,
  }) =>
      SyncMeta(
        updatedAt: identical(updatedAt, _unset) ? this.updatedAt : updatedAt as String?,
        pending: pending ?? this.pending,
        base: identical(base, _unset) ? this.base : base as String?,
        issue: identical(issue, _unset) ? this.issue : issue as String?,
        issueReason: identical(issueReason, _unset) ? this.issueReason : issueReason as String?,
        theirs: identical(theirs, _unset) ? this.theirs : theirs as String?,
        updatedBy: identical(updatedBy, _unset) ? this.updatedBy : updatedBy as String?,
      );

  @override
  bool operator ==(Object other) =>
      other is SyncMeta &&
      other.updatedAt == updatedAt &&
      other.pending == pending &&
      other.base == base &&
      other.issue == issue &&
      other.issueReason == issueReason &&
      other.theirs == theirs &&
      other.updatedBy == updatedBy;

  @override
  int get hashCode => Object.hash(updatedAt, pending, base, issue, issueReason, theirs, updatedBy);

  @override
  String toString() => 'SyncMeta(updatedAt: $updatedAt, pending: $pending, issue: $issue, '
      'issueReason: $issueReason, updatedBy: $updatedBy)';
}

const Object _unset = Object();

/// Valori di [SyncMeta.issue] nelle righe locali.
abstract final class SyncIssueCode {
  static const conflict = 'Conflict';
  static const rejected = 'Rejected';
}
