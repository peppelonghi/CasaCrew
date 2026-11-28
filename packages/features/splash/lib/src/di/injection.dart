import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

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
    SessionRepository sessionRepository,
  ) => SplashViewModel(
    coordinator: coordinator,
    connectivityService: connectivityService,
    sessionRepository: sessionRepository,
  );
}
