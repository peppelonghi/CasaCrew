import 'package:casacrew_common/casacrew_common.dart';

/// Riga rifiutata dal server: [label] è come chiamarla all'utente, [reason] la
/// regola violata (es. `social_draft_limit`).
final class Rejection {
  const Rejection(this.label, this.reason);

  final String label;
  final String reason;

  @override
  bool operator ==(Object other) => other is Rejection && other.label == label && other.reason == reason;

  @override
  int get hashCode => Object.hash(label, reason);

  @override
  String toString() => 'Rejection($label, $reason)';
}

/// Esito di un invio: righe in conflitto (stesso campo cambiato da altri) e
/// righe rifiutate dal server; restano in locale col problema segnato.
final class SyncResult {
  const SyncResult({this.conflicts = const [], this.rejections = const []});

  final List<String> conflicts;
  final List<Rejection> rejections;

  /// Lancia [SyncIssuesException] con entrambe le liste se almeno una non è
  /// vuota.
  void throwIfNotClean() {
    if (conflicts.isNotEmpty || rejections.isNotEmpty) {
      throw SyncIssuesException(conflicts: conflicts, rejections: rejections);
    }
  }
}

/// Dopo l'invio qualche riga resta in locale con un problema segnato
/// (`Conflict` o `Rejected`), con i dati dell'utente intatti: [conflicts] sono
/// quelle cambiate da altri, [rejections] quelle rifiutate da una regola del
/// server. Almeno una delle due liste non è vuota.
final class SyncIssuesException implements Exception {
  const SyncIssuesException({this.conflicts = const [], this.rejections = const []});

  final List<String> conflicts;
  final List<Rejection> rejections;

  @override
  String toString() => 'SyncIssuesException(conflicts: $conflicts, rejections: $rejections)';
}

/// Il messaggio per l'utente: elenca sia i rifiuti sia i conflitti, così
/// nessuno dei due si perde. [reasonText] traduce in parole le regole del
/// server di ogni feature; una regola sconosciuta ha un testo generico.
///
String syncIssuesMessage(
  SyncIssuesException error, {
  String? Function(String reason)? reasonText,
}) {
  String describe(String reason) => reasonText?.call(reason) ?? 'dati non accettati';
  return [
    if (error.rejections.isNotEmpty)
      'Non accettato dal server: '
          '${error.rejections.map((r) => '${r.label} (${describe(r.reason)})').join('; ')}.',
    if (error.conflicts.isNotEmpty) 'Cambiato anche da qualcun altro: ${error.conflicts.join(', ')}.',
    'Le tue modifiche sono conservate: vanno sistemate.',
  ].join(' ');
}

/// L'errore del sync per la UI, da usare nei repository.
/// - Righe rifiutate dal server: [GenericError] col codice della prima regola
///   violata (es. `social_draft_limit`).
/// - Solo conflitti: [GenericError] con codice [syncConflictCode]; la UI non
///   mostra Riprova (riprovare non li risolve).
/// - Tutto il resto (rete, accesso, server): l'errore com'è se è già un
///   [CasacrewError], altrimenti [GenericError] generico.
CasacrewError<dynamic> syncError(
  Object error, {
  String? Function(String reason)? reasonText,
}) {
  if (error is CasacrewError) return error;
  if (error is! SyncIssuesException) return const GenericError();
  final message = syncIssuesMessage(error, reasonText: reasonText);
  final rejection = error.rejections.isEmpty ? null : error.rejections.first;
  return GenericError(message, rejection?.reason ?? syncConflictCode);
}

/// Codice di [syncError] quando ci sono solo conflitti.
const syncConflictCode = 'sync_conflict';
