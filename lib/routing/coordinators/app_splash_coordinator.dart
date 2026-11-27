import 'package:injectable/injectable.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_splash/casacrew_splash.dart';
import '../placeholder_destination.dart';

/// Maps the splash feature's startup destination at the app boundary.
@LazySingleton(as: SplashCoordinator)
class AppSplashCoordinator implements SplashCoordinator {
  AppSplashCoordinator();

  @override
  GraphNode getStartDestination() => PlaceholderDestination.node;

  // MASON: app-coordinator-destinations (splash)
}
