/// Example feature module: routing graph (NavigationGraph), coordinator
/// (cross-feature destination contract), injectable micro-package and one
/// MVVM view (screen + viewmodel + state + intent). Copy this shape for new
/// features.
library;

export 'src/routing/splash_routing_module.dart';
export 'src/routing/splash_coordinator.dart';
export 'src/di/injection.module.dart' show CasacrewSplashPackageModule;
