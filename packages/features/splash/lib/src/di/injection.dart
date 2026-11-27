import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';

import '../presentation/splash_view/viewmodel/splash_viewmodel.dart';
import '../routing/splash_coordinator.dart';

@InjectableInit.microPackage()
void generateSplashModule() {}

@module
abstract class SplashInjectionModule {
  @injectable
  SplashViewModel splashViewModel(
    SplashCoordinator coordinator,
    ConnectivityService connectivityService,
  ) => SplashViewModel(
    coordinator: coordinator,
    connectivityService: connectivityService,
  );
}
