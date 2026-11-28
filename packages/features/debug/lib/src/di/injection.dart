import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import '../presentation/debug_view/viewmodel/debug_viewmodel.dart';

@InjectableInit.microPackage()
void generateDebugModule() {}

@module
abstract class DebugInjectionModule {
  @injectable
  DebugViewModel debugViewModel(
    ConnectivityService connectivityService,
  ) => DebugViewModel(connectivityService);

  // MASON: screen-viewmodels (debug)
}
