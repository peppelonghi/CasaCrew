import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import '../presentation/debug_view/viewmodel/debug_viewmodel.dart';
import '../routing/debug_coordinator.dart';

@InjectableInit.microPackage()
void generateDebugModule() {}

@module
abstract class DebugInjectionModule {
  @injectable
  DebugViewModel debugViewModel(
    ConnectivityService connectivityService,
    DebugCoordinator coordinator,
  ) => DebugViewModel(connectivityService, coordinator);

  // MASON: screen-viewmodels (debug)
}
