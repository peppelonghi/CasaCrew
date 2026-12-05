import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import '../../../routing/home_routing_module.dart';
import '../event/recent_event.dart';
import '../uimodel/recent_state.dart';

/// Recent tab: coordinates independent states for agenda ([CalendarRepository]),
/// latest drafts (first 5 generic drafts from [DraftRepository]), team agents
/// ([CrewRepository]), and materials.
class RecentViewModel extends BaseViewModel<UiState<RecentData>, RecentIntent> {
  /// Total number of drafts shown, including the featured one.
  static const recentLimit = 5;

  final DraftRepository _draftRepository;
  final CrewRepository _crewRepository;
  final CalendarRepository _calendarRepository;

  RecentViewModel(
    ConnectivityService connectivityService,
    this._draftRepository,
    this._crewRepository,
    this._calendarRepository,
  ) : super(
        const UiState<RecentData>(isLoading: false, data: RecentData()),
        connectivityService,
      ) {
    dispatch(const InitRecent());
  }

  @override
  void registerIntents() {
    onIntent<InitRecent>(_onInit);
    onIntent<RecentRefreshRequested>(_onRefresh);
    onIntent<RecentWorksRetryRequested>(_onWorksRetry);
    onIntent<RecentNewWorkRequested>(_onNewWork);
    onIntent<RecentNewTeamActivityRequested>(_onNewTeamActivity);
    onIntent<RecentDraftResumeRequested>(_onResume);
    onIntent<RecentShowAllDraftsRequested>(_onShowAll);
    onIntent<RecentAgendaConnectRequested>(_onAgendaConnect);
    onIntent<RecentAgendaOpenRequested>(_onAgendaOpen);
    onIntent<RecentAgendaRetryRequested>(_onAgendaRetry);
    onIntent<RecentManageTeamRequested>(_onManageTeam);
    onIntent<RecentAgentSelected>(_onAgentSelected);
    onIntent<RecentTeamRetryRequested>(_onTeamRetry);
    onIntent<RecentMaterialSelected>(_onMaterialSelected);
    onIntent<RecentShowAllMaterialsRequested>(_onShowAllMaterials);
    onIntent<RecentGuideRequested>(_onGuide);
  }

  RecentData get _current => state.data ?? const RecentData();

  Future<void> _onInit(
    InitRecent event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    _loadMaterials(emit);

    await Future.wait([
      _watchWorks(emit),
      _watchTeam(emit),
      _runAgendaAction(emit, _calendarRepository.getNextEvent),
    ]);
  }

  Future<void> _watchWorks(Emitter<UiState<RecentData>> emit) =>
      emit.forEach<Result<List<Draft>>>(
        _draftRepository.watchAll(),
        onData: (result) => switch (result) {
          Success(:final data) => state.copyWith(
            data: _current.copyWith(works: _recentWorks(data)),
          ),
          Failure() => state.copyWith(
            data: _current.copyWith(
              works: _current.works.copyWith(status: RecentStatus.error),
            ),
          ),
        },
        onError: (_, _) => state.copyWith(
          data: _current.copyWith(
            works: _current.works.copyWith(status: RecentStatus.error),
          ),
        ),
      );

  Future<void> _watchTeam(Emitter<UiState<RecentData>> emit) =>
      emit.forEach<Result<List<CrewMember>>>(
        _crewRepository.watchAll(),
        onData: (result) => switch (result) {
          Success(:final data) => state.copyWith(
            data: _current.copyWith(team: _recentTeam(data)),
          ),
          Failure() => state.copyWith(
            data: _current.copyWith(
              team: _current.team.copyWith(status: RecentSectionStatus.error),
            ),
          ),
        },
        onError: (_, _) => state.copyWith(
          data: _current.copyWith(
            team: _current.team.copyWith(status: RecentSectionStatus.error),
          ),
        ),
      );

  Future<void> _runAgendaAction(
    Emitter<UiState<RecentData>> emit,
    Future<Result<CalendarSummary>> Function() action,
  ) async {
    emit(
      state.copyWith(
        data: _current.copyWith(
          agenda: const RecentAgendaState(status: RecentAgendaStatus.loading),
        ),
      ),
    );
    final result = await action();
    final nextAgenda = switch (result) {
      Success(:final data) => _mapAgenda(data),
      Failure() => const RecentAgendaState(status: RecentAgendaStatus.error),
    };
    emit(state.copyWith(data: _current.copyWith(agenda: nextAgenda)));
  }

  RecentAgendaState _mapAgenda(CalendarSummary summary) {
    if (summary.status == CalendarConnectionStatus.disconnected) {
      return const RecentAgendaState(
        status: RecentAgendaStatus.disconnected,
      );
    }
    return RecentAgendaState(
      status: RecentAgendaStatus.connected,
      nextEvent: summary.nextEvent,
    );
  }

  void _loadMaterials(Emitter<UiState<RecentData>> emit) {
    emit(
      state.copyWith(
        data: _current.copyWith(
          materials: const RecentMaterialsState(
            status: RecentSectionStatus.empty,
          ),
        ),
      ),
    );
  }

  RecentWorksState _recentWorks(List<Draft> drafts) {
    if (drafts.isEmpty) {
      return const RecentWorksState(status: RecentStatus.empty);
    }
    final recent = drafts.take(recentLimit).toList();
    return RecentWorksState(
      status: RecentStatus.list,
      featured: recent.first,
      others: recent.skip(1).toList(),
    );
  }

  RecentTeamState _recentTeam(List<CrewMember> members) {
    final active = members.where((m) => m.active).toList();
    if (active.isEmpty) {
      return const RecentTeamState(status: RecentSectionStatus.empty);
    }
    return RecentTeamState(
      status: RecentSectionStatus.loaded,
      members: active,
    );
  }

  Future<void> _onRefresh(
    RecentRefreshRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    _loadMaterials(emit);
    await Future.wait([
      _refreshWorks(emit),
      _runAgendaAction(emit, _calendarRepository.getNextEvent),
    ]);
  }

  Future<void> _onWorksRetry(
    RecentWorksRetryRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    await _refreshWorks(emit);
  }

  Future<void> _refreshWorks(Emitter<UiState<RecentData>> emit) async {
    final works = _current.works;
    if (works.featured == null) {
      emit(
        state.copyWith(
          data: _current.copyWith(
            works: works.copyWith(status: RecentStatus.loading),
          ),
        ),
      );
    }
    final result = await _draftRepository.refresh();
    if (result is Failure<void>) {
      final latestWorks = _current.works;
      if (latestWorks.featured == null) {
        emit(
          state.copyWith(
            data: _current.copyWith(
              works: latestWorks.copyWith(status: RecentStatus.error),
            ),
          ),
        );
      }
    }
  }

  Future<void> _onNewWork(
    RecentNewWorkRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    emitEvent(
      NavigationEffect.go(
        HomeRoutingModule.studioNodeFor(event.kind),
        extra: const StudioDraftArgs(),
      ),
    );
  }

  Future<void> _onNewTeamActivity(
    RecentNewTeamActivityRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    emitEvent(NavigationEffect.go(HomeRoutingModule.teamNode));
  }

  Future<void> _onResume(
    RecentDraftResumeRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    // A saved work opens in the separate draft screen, never in the Studio.
    emitEvent(
      NavigationEffect.push(
        HomeRoutingModule.draftDetailNode,
        extra: StudioDraftArgs(event.draft),
      ),
    );
  }

  Future<void> _onShowAll(
    RecentShowAllDraftsRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    emitEvent(NavigationEffect.go(HomeRoutingModule.draftNode));
  }

  Future<void> _onAgendaConnect(
    RecentAgendaConnectRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    await _runAgendaAction(emit, _calendarRepository.connect);
  }

  Future<void> _onAgendaOpen(
    RecentAgendaOpenRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    // Dedicated agenda view will be wired when the route is added.
  }

  Future<void> _onAgendaRetry(
    RecentAgendaRetryRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    await _runAgendaAction(emit, _calendarRepository.getNextEvent);
  }

  Future<void> _onManageTeam(
    RecentManageTeamRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    emitEvent(NavigationEffect.go(HomeRoutingModule.teamNode));
  }

  Future<void> _onAgentSelected(
    RecentAgentSelected event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    emitEvent(NavigationEffect.go(HomeRoutingModule.teamNode));
  }

  Future<void> _onTeamRetry(
    RecentTeamRetryRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    emit(
      state.copyWith(
        data: _current.copyWith(
          team: const RecentTeamState(status: RecentSectionStatus.loading),
        ),
      ),
    );
    await _watchTeam(emit);
  }

  Future<void> _onMaterialSelected(
    RecentMaterialSelected event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    emitEvent(NavigationEffect.go(HomeRoutingModule.teamNode));
  }

  Future<void> _onShowAllMaterials(
    RecentShowAllMaterialsRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    emitEvent(NavigationEffect.go(HomeRoutingModule.teamNode));
  }

  Future<void> _onGuide(
    RecentGuideRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    // Guides & Lab route will be wired when available.
  }
}
