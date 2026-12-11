import 'package:casacrew_common/casacrew_common.dart';

import '../models/crew_member.dart';

/// La squadra dell'utente: da 1 a 3 [CrewMember], uno per ruolo.
///
/// Chi lo usa: tab Team ([watchAll], per tutta la vita del tab), schermata
/// Attività (il membro e il suo carattere), Modifica membro ([save]).
/// Implementazione: `CrewRepositoryImpl` nel modulo casacrew_assistant.
abstract class CrewRepository {
  /// I membri della squadra, nell'ordine dei ruoli.
  Stream<Result<List<CrewMember>>> watchAll();

  /// Crea o aggiorna il membro con il ruolo di [member].
  Future<Result<void>> save(CrewMember member);
}
