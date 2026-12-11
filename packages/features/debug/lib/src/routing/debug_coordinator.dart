import 'package:casacrew_navigation/casacrew_navigation.dart';

/// Cross-feature destinations the debug feature needs. Implemented by the
/// app shell (`AppDebugCoordinator`) so the feature never imports other
/// features directly.
///
/// Add one destination getter per external screen, importing the project's
/// navigation package for `GraphNode`:
///
///   GraphNode getHomeDestination();
///
/// then implement it in `AppDebugCoordinator` and inject this
/// coordinator into the ViewModel (`getIt<DebugCoordinator>()`).
abstract class DebugCoordinator {
  /// La prova di Gemini Nano (modulo assistant).
  GraphNode getNanoProbeDestination();
  // MASON: coordinator-destinations (debug)
}
