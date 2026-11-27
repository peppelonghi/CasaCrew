import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_core/casacrew_core.dart';

import '../../../routing/splash_coordinator.dart';
import '../event/splash_event.dart';
import '../uimodel/splash_data.dart';

/// Runs startup work, then navigates to the destination provided by the
/// app shell through [SplashCoordinator].
class SplashViewModel
    extends BaseViewModel<UiState<SplashData>, SplashIntent> {
  final SplashCoordinator _coordinator;

  SplashViewModel({
    required SplashCoordinator coordinator,
    required ConnectivityService connectivityService,
  }) : _coordinator = coordinator,
       super(
         const UiState<SplashData>(isLoading: true, data: SplashData()),
         connectivityService,
       ) {
    dispatch(const SplashStarted());
  }

  @override
  void registerIntents() {
    onIntent<SplashStarted>((event, emit) async {
      // Startup work (session check, remote config, ...) goes here.
      await Future.delayed(const Duration(milliseconds: 1500));
      if (emit.isDone) return;
      emitNavigation(NavigationEffect.go(_coordinator.getStartDestination()));
    });
  }
}
