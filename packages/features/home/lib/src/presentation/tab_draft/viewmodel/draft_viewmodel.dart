import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../../../routing/home_routing_module.dart';
import '../event/draft_event.dart';
import '../uimodel/draft_state.dart';
import '../uimodel/draft_ui_models.dart';

class DraftViewModel extends BaseViewModel<UiState<DraftData>, DraftIntent> {
  final DraftRepository _draftRepository;

  DraftViewModel(ConnectivityService connectivityService, this._draftRepository)
    : super(
        const UiState<DraftData>(isLoading: false, data: DraftData()),
        connectivityService,
      ) {
    dispatch(const InitDraft());
  }

  @override
  void registerIntents() {
    onIntent<InitDraft>(_onInit);
    onIntent<DraftRefreshRequested>(_onRefresh);
    onIntent<DraftFilterChanged>(_onFilterChanged);
    onIntent<DraftDeleteConfirmationRequested>(_onDeleteConfirmation);
    onIntent<DraftDeleteRequested>(_onDelete);
    onIntent<DraftCreateGraphicRequested>(_onCreateGraphic);
    onIntent<DraftEditRequested>(_onEdit);
  }

  Future<void> _onInit(
    InitDraft event,
    Emitter<UiState<DraftData>> emit,
  ) async {
    await emit.forEach<Result<List<Draft>>>(
      _draftRepository.watchAll(),
      onData: (result) {
        final current = state.data ?? const DraftData();
        return switch (result) {
          Success(:final data) => state.copyWith(
            data: current.copyWith(
              status: data.isEmpty
                  ? DraftListStatus.empty
                  : DraftListStatus.list,
              drafts: data,
            ),
          ),
          Failure() => state.copyWith(
            data: current.copyWith(status: DraftListStatus.error),
          ),
        };
      },
      onError: (_, _) {
        final current = state.data ?? const DraftData();
        return state.copyWith(
          data: current.copyWith(status: DraftListStatus.error),
        );
      },
    );
  }

  Future<void> _onRefresh(
    DraftRefreshRequested event,
    Emitter<UiState<DraftData>> emit,
  ) async {
    final current = state.data ?? const DraftData();
    if (current.drafts.isEmpty) {
      emit(
        state.copyWith(data: current.copyWith(status: DraftListStatus.loading)),
      );
    }
    final result = await _draftRepository.refresh();
    if (result is Failure<void>) {
      final latest = state.data ?? const DraftData();
      if (latest.drafts.isEmpty) {
        emit(
          state.copyWith(data: latest.copyWith(status: DraftListStatus.error)),
        );
      }
    }
  }

  Future<void> _onDeleteConfirmation(
    DraftDeleteConfirmationRequested event,
    Emitter<UiState<DraftData>> emit,
  ) async {
    emitEvent(ConfirmDeleteDraftEffect(event.id));
  }

  Future<void> _onDelete(
    DraftDeleteRequested event,
    Emitter<UiState<DraftData>> emit,
  ) async {
    await _draftRepository.delete(event.id);
  }

  Future<void> _onCreateGraphic(
    DraftCreateGraphicRequested event,
    Emitter<UiState<DraftData>> emit,
  ) async {
    emitEvent(
      NavigationEffect.go(
        HomeRoutingModule.studioNode,
        extra: const StudioDraftArgs(),
      ),
    );
  }

  Future<void> _onFilterChanged(
    DraftFilterChanged event,
    Emitter<UiState<DraftData>> emit,
  ) async {
    final current = state.data ?? const DraftData();
    emit(state.copyWith(data: current.copyWith(filter: event.filter)));
  }

  Future<void> _onEdit(
    DraftEditRequested event,
    Emitter<UiState<DraftData>> emit,
  ) async {
    emitEvent(
      NavigationEffect.push(
        HomeRoutingModule.draftDetailNode,
        extra: StudioDraftArgs(event.draft),
      ),
    );
  }
}
