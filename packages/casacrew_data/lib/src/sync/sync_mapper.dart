import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'sync_field.dart';

/// Come [LocalFirstSync] passa una riga tra locale e server: una
/// implementazione per tabella.
abstract interface class SyncMapper<E extends SyncableEntity<E>, R extends RemoteRow> {
  /// Riga locale → riga da inviare al server.
  R toRemote(E entity);

  /// Riga del server → riga locale, già allineata (non `pending`).
  E toEntity(R remote);

  /// Come chiamare la riga nel messaggio di conflitto (es. il titolo).
  String label(E entity);

  /// I campi confrontati nel conflitto e salvati in `syncBase`/`syncTheirs`.
  List<SyncField<E>> get fields;
}
