import 'syncable_entity.dart';

/// Contratto comune delle sorgenti locali sincronizzate col server.
abstract interface class SyncLocalDataSource<E extends SyncableEntity<E>> {
  /// Le righe da mostrare, senza quelle cancellate. Emette subito lo stato
  /// attuale e poi a ogni modifica.
  Stream<List<E>> watchAll();

  /// Le righe con questi id, senza quelle cancellate: una query mirata, non
  /// l'elenco intero.
  Future<List<E>> findAll(Iterable<String> ids);

  Future<void> save(E row);

  /// Modificate in locale e da inviare al server.
  Future<List<E>> pending();

  /// Inviata con successo: non è più in attesa, ricorda la versione del server
  /// [updatedAt] e la sua copia [base] (campi in JSON) per il prossimo
  /// confronto; un eventuale problema precedente è risolto.
  Future<void> markSynced(String id, {String? updatedAt, String? base});

  /// Toglie la riga, es. quando l'utente scarta una novità rifiutata dal
  /// server che lì non è mai esistita.
  Future<void> remove(String id);

  /// Allinea il locale all'elenco completo del server: aggiorna e aggiunge, e
  /// toglie le righe che sul server non esistono più. Le righe protette
  /// (`pending` o con `syncIssue`) non si toccano.
  /// Un elenco vuoto non cancella nulla: è più probabile un accesso rifiutato
  /// che un server svuotato.
  Future<void> mirrorRemote(List<E> rows);
}
