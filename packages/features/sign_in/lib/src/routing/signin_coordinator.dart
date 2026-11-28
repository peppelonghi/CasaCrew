import 'package:casacrew_navigation/casacrew_navigation.dart';

/// Cross-feature destinations the signin feature needs. Implemented by the
/// app shell (`AppSigninCoordinator`) so the feature never imports other
/// features directly.
///
/// Add one destination getter per external screen, importing the project's
/// navigation package for `GraphNode`:
///
///   GraphNode getHomeDestination();
///
/// then implement it in `AppSigninCoordinator` and inject this
/// coordinator into the ViewModel (`getIt<SigninCoordinator>()`).
abstract class SigninCoordinator {
  GraphNode getHomeDestination();
}
