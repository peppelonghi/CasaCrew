import 'package:casacrew_navigation/casacrew_navigation.dart';

/// Cross-feature destinations the splash feature needs. Implemented by the app
/// shell (`AppSplashCoordinator`) so the feature never imports other features
/// directly.
abstract class SplashCoordinator {
  /// First screen shown once startup is done.

  GraphNode getSignin();

  GraphNode getHomeDestination();
}
