import 'package:casacrew_common/casacrew_common.dart';

import '../models/crew_member.dart';
import '../models/crew_task.dart';
import '../models/generated_text.dart';

/// Esegue un [CrewTask] qualsiasi con il [TaskGenerator] del suo tipo.
///
/// Serve perché la schermata Attività conosce il tipo solo a runtime (arriva
/// dagli argomenti di navigazione): non può chiedere alla DI un
/// `TaskGenerator<FirstReplyTask>`. L'implementazione (`CrewTaskRunnerImpl`)
/// è un **Registry**: per ogni `CrewTaskKind` un generator da modello e uno
/// AI, e [run] sceglie in base a `source`.
abstract interface class CrewTaskRunner {
  /// [source] è chi deve scrivere il testo, scelto dal consulente: modello o
  /// AI. Il risultato dice chi l'ha scritto davvero ([GeneratedText.origin]):
  /// se l'AI non risponde il testo è da modello.
  Future<Result<GeneratedText>> run(
    CrewTask task,
    CrewMember persona, {
    TextOrigin source = TextOrigin.template,
  });
}
