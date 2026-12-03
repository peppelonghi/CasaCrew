import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../../../routing/home_routing_module.dart';
import '../event/recent_event.dart';
import '../uimodel/recent_state.dart';

/// Recent tab: latest drafts from [DraftRepository], ordered newest first.
class RecentViewModel extends BaseViewModel<UiState<RecentData>, RecentIntent> {
  /// Total number of drafts shown, including the featured one.
  static const recentLimit = 5;

  final DraftRepository _draftRepository;

  RecentViewModel(
    ConnectivityService connectivityService,
    this._draftRepository,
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
    onIntent<RecentNewWorkRequested>(_onNewWork);
    onIntent<RecentDraftResumeRequested>(_onResume);
    onIntent<RecentShowAllDraftsRequested>(_onShowAll);
  }

  Future<void> _onInit(
    InitRecent event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    await emit.forEach<Result<List<Draft>>>(
      _draftRepository.watchAll(),
      onData: (result) {
        final current = state.data ?? const RecentData();
        return switch (result) {
          Success(:final data) => state.copyWith(data: _recent(data)),
          Failure() => state.copyWith(
            data: current.copyWith(status: RecentStatus.error),
          ),
        };
      },
      onError: (_, _) {
        final current = state.data ?? const RecentData();
        return state.copyWith(
          data: current.copyWith(status: RecentStatus.error),
        );
      },
    );
  }

  RecentData _recent(List<Draft> drafts) {
    if (drafts.isEmpty) return const RecentData(status: RecentStatus.empty);
    final recent = drafts.take(recentLimit).toList();
    return RecentData(
      status: RecentStatus.list,
      featured: recent.first,
      others: recent.skip(1).toList(),
    );
  }

  Future<void> _onRefresh(
    RecentRefreshRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    final current = state.data ?? const RecentData();
    final hasDrafts = current.featured != null;
    if (!hasDrafts) {
      emit(
        state.copyWith(data: current.copyWith(status: RecentStatus.loading)),
      );
    }
    final result = await _draftRepository.refresh();
    if (result is Failure<void>) {
      final latest = state.data ?? const RecentData();
      if (latest.featured == null) {
        emit(state.copyWith(data: latest.copyWith(status: RecentStatus.error)));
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

  Future<void> _onResume(
    RecentDraftResumeRequested event,
    Emitter<UiState<RecentData>> emit,
  ) async {
    emitEvent(
      NavigationEffect.go(
        // Open Graphics or Post based on the draft kind.
        HomeRoutingModule.studioNodeFor(event.draft.kind),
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

}
