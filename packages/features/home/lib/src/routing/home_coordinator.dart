import 'package:casacrew_navigation/casacrew_navigation.dart';

/// Cross-feature destinations the home feature needs. Implemented by the
/// app shell (`AppHomeCoordinator`) so the feature never imports other
/// features directly.
abstract class HomeCoordinator {
  GraphNode getSigninDestination();
  GraphNode getProfileDestination();
  GraphNode getDebugDestination();
  GraphNode getAmministrazioneDestination();
  /// Un'attività con un membro della squadra. Argomenti: `TeamTaskArgs`.
  GraphNode getCrewTaskDestination();

  /// La modifica di un membro della squadra. Argomenti: `TeamMemberArgs`.
  GraphNode getCrewMemberEditDestination();
  // MASON: coordinator-destinations (home)
}
