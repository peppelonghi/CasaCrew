import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

/// Cosa può chiedere la UI del tab Team al [TeamViewModel].
sealed class TeamIntent extends UiIntent {
  const TeamIntent();
}

/// Parte dal costruttore del ViewModel: ascolta la squadra finché il tab è
/// aperto (ogni modifica salvata arriva da sola).
class InitTeam extends TeamIntent {
  const InitTeam();
}

/// "Riprova" dopo un errore di caricamento: rilancia [InitTeam].
class TeamRetryRequested extends TeamIntent {
  const TeamRetryRequested();
}

/// Tap su un'attività di una card.
class TeamTaskSelected extends TeamIntent {
  const TeamTaskSelected(this.role, this.kind);

  final CrewRole role;
  final CrewTaskKind kind;
}

/// Tap sulla matita di una card.
class TeamMemberEditRequested extends TeamIntent {
  const TeamMemberEditRequested(this.role);

  final CrewRole role;
}
