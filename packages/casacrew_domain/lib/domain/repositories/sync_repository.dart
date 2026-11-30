import 'package:casacrew_common/casacrew_common.dart';

/// Quando i dati del dispositivo si allineano col server.
///
/// Dopo [start] il sync parte da solo: al login (aprendo il database di
/// quell'utente), quando l'app torna in primo piano e quando torna la rete.
/// Le schermate chiamano [syncNow] per il pull-to-refresh.
abstract class SyncRepository {
  /// Da chiamare una volta all'avvio dell'app.
  Future<void> start();

  /// Invia le modifiche in attesa e scarica quelle fatte altrove. Se un sync è
  /// già in corso restituisce quello.
  Future<Result<void>> syncNow();

  /// Modifiche dell'utente collegato non ancora arrivate al server. Da
  /// controllare prima del logout: se non è zero, avvisare l'utente.
  Future<int> pendingCount();

  /// Rilascia listener e risorse del sync alla chiusura della DI.
  Future<void> dispose();
}
