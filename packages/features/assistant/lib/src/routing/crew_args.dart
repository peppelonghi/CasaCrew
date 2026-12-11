import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

/// Argomenti della schermata Attività: chi (ruolo del membro) e cosa (tipo di
/// attività). Dalla home arrivano come `TeamTaskArgs` e li converte lo shell.
class CrewTaskArgs extends NavigationArgs {
  const CrewTaskArgs({required this.role, required this.kind});

  final CrewRole role;
  final CrewTaskKind kind;
}

/// Argomenti di Modifica membro: il ruolo del membro da modificare.
class CrewMemberArgs extends NavigationArgs {
  const CrewMemberArgs(this.role);

  final CrewRole role;
}
