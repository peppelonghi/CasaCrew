import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:flutter/foundation.dart' show debugPrint;

import '../../../routing/home_coordinator.dart';
import '../../../routing/team_args.dart';
import '../event/team_event.dart';
import '../uimodel/team_state.dart';

/// ViewModel del tab Team.
///
/// - Legge la squadra da [CrewRepository] e prepara una [TeamCardUiModel]
///   per ogni membro attivo.
/// - Al tap su un'attività o sulla matita apre le schermate della feature
///   crew: la destinazione la dà [HomeCoordinator] (implementato nello
///   shell), gli argomenti sono [TeamTaskArgs] / [TeamMemberArgs].
class TeamViewModel extends BaseViewModel<UiState<TeamData>, TeamIntent> {
  TeamViewModel(
    this._crewRepository,
    this._coordinator,
    ConnectivityService connectivityService,
  ) : super(const UiState<TeamData>(data: TeamData()), connectivityService) {
    dispatch(const InitTeam());
  }
  final CrewRepository _crewRepository;
  final HomeCoordinator _coordinator;

  TeamData get _data => state.data ?? const TeamData();

  @override
  void registerIntents() {
    onIntent<InitTeam>(_onInit);
    onIntent<TeamRetryRequested>(_onRetry);
    onIntent<TeamTaskSelected>(_onTaskSelected);
    onIntent<TeamMemberEditRequested>(_onMemberEditRequested);
  }

  /// Ascolta [CrewRepository.watchAll] per tutta la vita dell'handler
  /// (`streamAction`): ogni lista nuova diventa card, un errore diventa
  /// [TeamStatus.error].
  Future<void> _onInit(InitTeam event, Emitter<UiState<TeamData>> emit) {
    emit(state.copyWith(data: _data.copyWith(status: TeamStatus.loading)));
    return streamAction<List<CrewMember>>(
      emit,
      stream: _crewRepository.watchAll,
      onSuccess: (members) => emit(
        state.copyWith(
          data: TeamData(status: TeamStatus.list, cards: members.toTeamCards()),
        ),
      ),
      onFailure: (_) =>
          emit(state.copyWith(data: _data.copyWith(status: TeamStatus.error))),
    );
  }

  void _onRetry(TeamRetryRequested event, Emitter<UiState<TeamData>> emit) {
    dispatch(const InitTeam());
  }

  void _onTaskSelected(
    TeamTaskSelected event,
    Emitter<UiState<TeamData>> emit,
  ) {
    // Quando tocchi un'attività, naviga alla vista dei dettagli.
    // Solo chi ha ruoli da "operatore" vede la matita, quindi per come è
    // costruito il tab, non devi fare filtri qui: se il tap è permesso
    // dall'UI, la navigazione la decidiamo sempre dal ViewModel.
    final destination = _coordinator.getCrewTaskDestination();
    final args = TeamTaskArgs(role: event.role, kind: event.kind);
    debugPrint(
      'Casacrew --> [TeamViewModel] _onTaskSelected '
      'destination=${destination.path} role=${args.role} kind=${args.kind}',
    );
    emitNavigation(NavigationEffect.push(destination, extra: args));
  }

  void _onMemberEditRequested(
    TeamMemberEditRequested event,
    Emitter<UiState<TeamData>> emit,
  ) {
    emitNavigation(
      NavigationEffect.push(
        _coordinator.getCrewMemberEditDestination(),
        extra: TeamMemberArgs(event.role),
      ),
    );
  }
}
