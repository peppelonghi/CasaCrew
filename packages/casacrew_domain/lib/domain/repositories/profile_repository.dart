import 'package:casacrew_common/casacrew_common.dart';

import '../models/profile.dart';

/// Contratto per leggere e aggiornare il profilo dell'utente (local-first).
abstract class ProfileRepository {
  /// Osserva il profilo dell'utente corrente dal database locale.
  Stream<Result<Profile?>> watch();

  /// Salva il profilo in locale (pending) e tenta l'invio al server.
  Future<Result<void>> save(Profile profile);

  /// Sincronizza con il server (invia modifiche pendenti e scarica il profilo).
  Future<Result<void>> refresh();
}
