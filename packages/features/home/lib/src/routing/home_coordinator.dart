import 'package:flutter/widgets.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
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
  /// Apre Platinotto (bottom sheet) sopra la home. Restituisce la bozza
  /// da aprire nello Studio, se Platinotto ne ha preparata una.
  Future<Draft?> openPlatinotto(BuildContext context);
  // MASON: coordinator-destinations (home)
}
