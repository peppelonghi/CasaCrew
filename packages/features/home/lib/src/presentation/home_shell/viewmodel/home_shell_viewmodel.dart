import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../../../routing/home_coordinator.dart';
import '../event/home_shell_event.dart';
import '../uimodel/home_shell_state.dart';

class HomeShellViewModel
    extends BaseViewModel<UiState<HomeShellData>, HomeShellIntent> {
  final SessionRepository _sessionRepository;
  final HomeCoordinator _coordinator;

  HomeShellViewModel(
    ConnectivityService connectivityService,
    this._sessionRepository,
    this._coordinator,
  ) : super(
        const UiState<HomeShellData>(isLoading: false, data: HomeShellData()),
        connectivityService,
      ) {
    dispatch(const InitHomeShell());
  }

  @override
  void registerIntents() {
    onIntent<InitHomeShell>(_onInit);
    onIntent<OpenMoreMenuRequested>(_onOpenMoreMenu);
    onIntent<MoreMenuDestinationSelected>(_onMoreMenuDestinationSelected);
    onIntent<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onInit(
    InitHomeShell event,
    Emitter<UiState<HomeShellData>> emit,
  ) async {}

  Future<void> _onOpenMoreMenu(
    OpenMoreMenuRequested event,
    Emitter<UiState<HomeShellData>> emit,
  ) async {
    emitEvent(const ShowMoreMenuEffect());
  }

  Future<void> _onMoreMenuDestinationSelected(
    MoreMenuDestinationSelected event,
    Emitter<UiState<HomeShellData>> emit,
  ) async {
    logDiagnostic('MoreMenuDestinationSelected: ${event.destination.name}');
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<UiState<HomeShellData>> emit,
  ) async {
    logDiagnostic('LogoutRequested starting signOut');
    await networkAction(
      emit,
      action: () => _sessionRepository.signOut(),
      onSuccess: (_) {
        logDiagnostic('LogoutRequested success');
        emitNavigation(
          NavigationEffect.go(_coordinator.getSigninDestination()),
        );
      },
      onFailure: (error) {
        logDiagnostic('LogoutRequested failure: ${error.message}');
      },
    );
  }
}
