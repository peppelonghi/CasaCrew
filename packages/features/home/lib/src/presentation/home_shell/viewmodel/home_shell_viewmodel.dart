import 'dart:async';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../../../routing/home_coordinator.dart';
import '../../../routing/home_routing_module.dart';
import '../event/home_shell_event.dart';
import '../uimodel/home_shell_state.dart';

class HomeShellViewModel
    extends BaseViewModel<UiState<HomeShellData>, HomeShellIntent> {
  final SessionRepository _sessionRepository;
  final ProfileRepository _profileRepository;
  final HomeCoordinator _coordinator;
  final PlatinottoManager _platinottoManager;
  StreamSubscription<Result<Profile?>>? _profileSubscription;

  HomeShellViewModel(
    ConnectivityService connectivityService,
    this._sessionRepository,
    this._profileRepository,
    this._coordinator,
    this._platinottoManager,
  ) : super(
         const UiState<HomeShellData>(isLoading: false, data: HomeShellData()),
         connectivityService,
       ) {
    dispatch(const InitHomeShell());
  }

  @override
  void registerIntents() {
    onIntent<InitHomeShell>(_onInit);
    onIntent<HomeShellProfileSynced>(_onProfileSynced);
    onIntent<OpenMoreMenuRequested>(_onOpenMoreMenu);
    onIntent<MoreMenuDestinationSelected>(_onMoreMenuDestinationSelected);
    onIntent<ProfilePressed>(
      (_, _) async => emitNavigation(
        NavigationEffect.push(_coordinator.getProfileDestination()),
      ),
    );
    onIntent<LogoutRequested>(_onLogoutRequested);
    onIntent<PlatinottoRequested>(
      (_, _) => emitEvent(const ShowPlatinottoEffect()),
    );
    onIntent<PlatinottoDraftOpened>(
      (e, _) => emitNavigation(
        NavigationEffect.go(
          HomeRoutingModule.studioNodeFor(e.draft.kind),
          extra: StudioDraftArgs(e.draft),
        ),
      ),
    );
  }

  Future<void> _onInit(
    InitHomeShell event,
    Emitter<UiState<HomeShellData>> emit,
  ) async {
    _profileSubscription ??= _profileRepository.watch().listen((result) {
      if (result case Success(:final data)) {
        dispatch(HomeShellProfileSynced(data));
      }
    });
  }

  Future<void> _onProfileSynced(
    HomeShellProfileSynced event,
    Emitter<UiState<HomeShellData>> emit,
  ) async {
    final current = state.data ?? const HomeShellData();
    emit(
      state.copyWith(
        data: current.copyWith(
          profile: event.profile,
          isProfileLoading: event.profile == null,
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _profileSubscription?.cancel();
    return super.close();
  }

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
    switch (event.destination) {
      case HomeMoreDestination.agenda:
        emitNavigation(NavigationEffect.go(HomeRoutingModule.agendaNode));
      case HomeMoreDestination.admin:
        emitNavigation(
          NavigationEffect.push(_coordinator.getAmministrazioneDestination()),
        );
      case HomeMoreDestination.debug:
        emitNavigation(
          NavigationEffect.push(_coordinator.getDebugDestination()),
        );
      case HomeMoreDestination.materials:
      case HomeMoreDestination.gallery:
        break;
    }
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
        _platinottoManager.reset();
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
