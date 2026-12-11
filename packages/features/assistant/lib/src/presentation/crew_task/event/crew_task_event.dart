import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import '../../../domain/domain.dart';

/// Cosa può chiedere la schermata Attività al [CrewTaskViewModel].
sealed class CrewTaskIntent extends UiIntent {
  const CrewTaskIntent();
}

/// Arriva dagli argomenti di navigazione: membro e attività scelti.
class InitCrewTask extends CrewTaskIntent {
  const InitCrewTask(this.role, this.kind);

  final CrewRole role;
  final CrewTaskKind kind;
}

class CrewTaskPropertySelected extends CrewTaskIntent {
  const CrewTaskPropertySelected(this.index);

  final int index;
}

class CrewTaskClientChanged extends CrewTaskIntent {
  const CrewTaskClientChanged(this.value);

  final String value;
}

class CrewTaskToneChanged extends CrewTaskIntent {
  const CrewTaskToneChanged(this.tone);

  final Character tone;
}

/// Il consulente sceglie chi scrive il testo: modello o AI.
class CrewTaskSourceChanged extends CrewTaskIntent {
  const CrewTaskSourceChanged(this.source);

  final TextOrigin source;
}

/// "Prepara il testo" e "Rigenera".
class CrewTaskGenerateRequested extends CrewTaskIntent {
  const CrewTaskGenerateRequested();
}

/// Modifiche a mano del testo preparato.
class CrewTaskTextChanged extends CrewTaskIntent {
  const CrewTaskTextChanged(this.value);

  final String value;
}

class CrewTaskCopyRequested extends CrewTaskIntent {
  const CrewTaskCopyRequested();
}

class CrewTaskBackRequested extends CrewTaskIntent {
  const CrewTaskBackRequested();
}

/// Effetti una tantum per la View della schermata Attività.
sealed class CrewTaskEffect extends UiEffect {
  const CrewTaskEffect();
}

/// Copia [text] negli appunti.
class CrewTaskCopyEffect extends CrewTaskEffect {
  const CrewTaskCopyEffect(this.text);

  final String text;
}
