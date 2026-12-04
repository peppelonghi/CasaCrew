import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

/// Argomenti con cui il tab Team apre la schermata Attività (feature crew).
///
/// La home non può usare `CrewTaskArgs` perché non importa la feature crew:
/// manda questi e lo shell li converte (`AppRouter.registerNavigationArgs`,
/// `NavigationArgsRegistry`).
class TeamTaskArgs extends NavigationArgs {
  const TeamTaskArgs({required this.role, required this.kind});

  final CrewRole role;
  final CrewTaskKind kind;
}

/// Argomenti con cui il tab Team apre Modifica membro. Convertiti in
/// `CrewMemberArgs` dallo shell, come [TeamTaskArgs].
class TeamMemberArgs extends NavigationArgs {
  const TeamMemberArgs(this.role);

  final CrewRole role;
}
