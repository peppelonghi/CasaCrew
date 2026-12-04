import 'package:casacrew_common/casacrew_common.dart';

import '../models/crew_member.dart';
import '../models/crew_task.dart';
import '../models/generated_text.dart';

/// Come si scrive il testo di un tipo di attività [T]. Pattern **Strategy**.
///
/// Un'implementazione per ogni tipo, in casacrew_data. Oggi sono tutte da
/// modello (`TemplateTaskGenerator`); una da AI avrà lo stesso contratto, e
/// per usarla basta cambiare la sua riga nel Registry
/// (`CrewTaskRunnerImpl.defaults`). Il dominio non sa quale c'è dietro.
///
/// [persona] dà nome e carattere; il tono da usare è [CrewTask.tone], che
/// l'utente può aver cambiato rispetto al carattere.
abstract interface class TaskGenerator<T extends CrewTask> {
  Future<Result<GeneratedText>> generate(T task, CrewMember persona);
}
