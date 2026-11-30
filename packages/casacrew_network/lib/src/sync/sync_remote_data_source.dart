/// Riga di una tabella sincronizzata: [updatedAt] è la versione decisa dal
/// server.
abstract interface class RemoteRow {
  String get id;
  String? get updatedAt;
}

/// Esito di un salvataggio sul server. I guasti (rete, accesso, server giù)
/// non sono esiti: restano eccezioni.
sealed class SaveResult<R> {
  const SaveResult();
}

/// Salvata: [row] è com'è ora sul server, con la nuova versione.
final class SavedRow<R> extends SaveResult<R> {
  const SavedRow(this.row);
  final R row;
}

/// Qualcun altro l'ha cambiata dopo l'ultimo scarico: non si è scritto nulla.
final class SaveConflict<R> extends SaveResult<R> {
  const SaveConflict();
}

/// Rompe una regola del database (vincolo o trigger): non si è scritto nulla,
/// riprovare non serve.
final class SaveRejected<R> extends SaveResult<R> {
  const SaveRejected(this.reason);
  final String reason;
}

/// Contratto comune delle tabelle sincronizzate col client.
abstract interface class SyncRemoteDataSource<R extends RemoteRow> {
  /// Tutte le righe, anche quelle cancellate (`deletedAt` valorizzato): il
  /// sync le nasconde in locale.
  Future<List<R>> fetchAll();

  /// La riga com'è ora sul server; `null` se non esiste.
  Future<R?> fetch(String id);

  /// Salva solo se sul server la riga è ancora alla versione
  /// [expectedUpdatedAt] (quella scaricata dal client). `null` = riga mai
  /// inviata.
  Future<SaveResult<R>> save(R row, {required String? expectedUpdatedAt});
}
