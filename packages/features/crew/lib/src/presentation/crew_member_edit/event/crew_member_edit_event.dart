import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

/// Cosa può chiedere la schermata Modifica membro al
/// [CrewMemberEditViewModel].
sealed class CrewMemberEditIntent extends UiIntent {
  const CrewMemberEditIntent();
}

/// Arriva dagli argomenti di navigazione.
class InitCrewMemberEdit extends CrewMemberEditIntent {
  const InitCrewMemberEdit(this.role);

  final CrewRole role;
}

class CrewMemberNameChanged extends CrewMemberEditIntent {
  const CrewMemberNameChanged(this.value);

  final String value;
}

class CrewMemberCharacterChanged extends CrewMemberEditIntent {
  const CrewMemberCharacterChanged(this.character);

  final Character character;
}

class CrewMemberSaveRequested extends CrewMemberEditIntent {
  const CrewMemberSaveRequested();
}

class CrewMemberBackRequested extends CrewMemberEditIntent {
  const CrewMemberBackRequested();
}
