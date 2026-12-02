/// Cross-feature destinations the profile feature needs. Implemented by the
/// app shell (`AppProfileCoordinator`) so the feature never imports other
/// features directly.
///
/// Add one destination getter per external screen, importing the project's
/// navigation package for `GraphNode`:
///
///   GraphNode getHomeDestination();
///
/// then implement it in `AppProfileCoordinator` and inject this
/// coordinator into the ViewModel (`getIt<ProfileCoordinator>()`).
abstract class ProfileCoordinator {
  // MASON: coordinator-destinations (profile)
}
