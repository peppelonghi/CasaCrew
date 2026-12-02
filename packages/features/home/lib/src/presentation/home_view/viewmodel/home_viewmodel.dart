import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../../../routing/home_routing_module.dart';
import '../event/home_event.dart';
import '../uimodel/home_state.dart';

/// Tab Recenti: le ultime bozze dal [DraftRepository] (local-first, già
/// ordinate dalla più recente).
class HomeViewModel extends BaseViewModel<UiState<HomeData>, HomeIntent> {
  /// Quante bozze mostra Recenti in tutto (in evidenza + altre).
  static const recentLimit = 5;

  final DraftRepository _draftRepository;

  HomeViewModel(ConnectivityService connectivityService, this._draftRepository)
    : super(
        const UiState<HomeData>(isLoading: false, data: HomeData()),
        connectivityService,
      ) {
    dispatch(const InitHome());
  }

  @override
  void registerIntents() {
    onIntent<InitHome>(_onInit);
    onIntent<HomeRefreshRequested>(_onRefresh);
    onIntent<HomeNewWorkRequested>(_onNewWork);
    onIntent<HomeDraftResumeRequested>(_onResume);
    onIntent<HomeShowAllDraftsRequested>(_onShowAll);
  }

  Future<void> _onInit(InitHome event, Emitter<UiState<HomeData>> emit) async {
    await emit.forEach<Result<List<Draft>>>(
      _draftRepository.watchAll(),
      onData: (result) {
        final current = state.data ?? const HomeData();
        return switch (result) {
          Success(:final data) => state.copyWith(data: _recent(data)),
          Failure() => state.copyWith(
            data: current.copyWith(status: RecentStatus.error),
          ),
        };
      },
      onError: (_, _) {
        final current = state.data ?? const HomeData();
        return state.copyWith(
          data: current.copyWith(status: RecentStatus.error),
        );
      },
    );
  }

  HomeData _recent(List<Draft> drafts) {
    if (drafts.isEmpty) return const HomeData(status: RecentStatus.empty);
    final recent = drafts.take(recentLimit).toList();
    return HomeData(
      status: RecentStatus.list,
      featured: recent.first,
      others: recent.skip(1).toList(),
    );
  }

  Future<void> _onRefresh(
    HomeRefreshRequested event,
    Emitter<UiState<HomeData>> emit,
  ) async {
    final current = state.data ?? const HomeData();
    final hasDrafts = current.featured != null;
    if (!hasDrafts) {
      emit(state.copyWith(data: current.copyWith(status: RecentStatus.loading)));
    }
    final result = await _draftRepository.refresh();
    if (result is Failure<void>) {
      final latest = state.data ?? const HomeData();
      if (latest.featured == null) {
        emit(state.copyWith(data: latest.copyWith(status: RecentStatus.error)));
      }
    }
  }

  Future<void> _onNewWork(
    HomeNewWorkRequested event,
    Emitter<UiState<HomeData>> emit,
  ) async {
    emitEvent(
      NavigationEffect.go(
        HomeRoutingModule.studioNode,
        extra: const StudioDraftArgs(),
      ),
    );
  }

  Future<void> _onResume(
    HomeDraftResumeRequested event,
    Emitter<UiState<HomeData>> emit,
  ) async {
    emitEvent(
      NavigationEffect.go(
        // Grafiche o Post, in base al tipo della bozza.
        HomeRoutingModule.studioNodeFor(event.draft.kind),
        extra: StudioDraftArgs(event.draft),
      ),
    );
  }

  Future<void> _onShowAll(
    HomeShowAllDraftsRequested event,
    Emitter<UiState<HomeData>> emit,
  ) async {
    emitEvent(NavigationEffect.go(HomeRoutingModule.draftNode));
  }
}
