import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_core/casacrew_core.dart';

import '../../../routing/splash_coordinator.dart';
import '../event/splash_event.dart';
import '../uimodel/splash_data.dart';

/// Runs startup work, then navigates to the destination provided by the
/// app shell through [SplashCoordinator].
class SplashViewModel extends BaseViewModel<UiState<SplashData>, SplashIntent> {
  final SplashCoordinator _coordinator;
  final SessionRepository _sessionRepository;

  SplashViewModel({
    required SplashCoordinator coordinator,
    required ConnectivityService connectivityService,
    required SessionRepository sessionRepository,
  }) : _coordinator = coordinator,
       _sessionRepository = sessionRepository,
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
      var hasAccess = false;
      if (_sessionRepository.currentSession != null) {
        final accessResult = await _sessionRepository.checkAccess();
        if (emit.isDone) return;
        hasAccess = switch (accessResult) {
          Success(:final data) => data,
          Failure() => false,
        };
        if (!hasAccess) {
          await _sessionRepository.signOut();
          if (emit.isDone) return;
        }
      }
      final destination = hasAccess
          ? _coordinator.getHomeDestination()
          : _coordinator.getSignin();
      emitNavigation(NavigationEffect.go(destination));
    });
  }
}
