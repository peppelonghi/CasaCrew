/// Cross-feature destinations the amministrazione feature needs. Implemented by the
/// app shell (`AppAmministrazioneCoordinator`) so the feature never imports other
/// features directly.
///
/// Add one destination getter per external screen, importing the project's
/// navigation package for `GraphNode`:
///
///   GraphNode getHomeDestination();
///
/// then implement it in `AppAmministrazioneCoordinator` and inject this
/// coordinator into the ViewModel (`getIt<AmministrazioneCoordinator>()`).
abstract class AmministrazioneCoordinator {
  // MASON: coordinator-destinations (amministrazione)
}
