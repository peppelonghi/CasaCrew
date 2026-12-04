import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import '../../../routing/home_routing_module.dart';
import '../../studio_shared/studio_graphic_exporter.dart';
import '../event/draft_detail_event.dart';
import '../uimodel/draft_detail_state.dart';

class DraftDetailViewModel
    extends BaseViewModel<UiState<DraftDetailData>, DraftDetailIntent> {
  final DraftRepository _draftRepository;
  final StudioGraphicExporter _exporter;

  DraftDetailViewModel(
    ConnectivityService connectivityService,
    this._draftRepository, [
    StudioGraphicExporter? exporter,
  ]) : _exporter = exporter ?? StudioGraphicExporter(),
       super(
         const UiState<DraftDetailData>(
           isLoading: false,
           data: DraftDetailData(),
         ),
         connectivityService,
       );

  @override
  void registerIntents() {
    onIntent<InitDraftDetail>(_onInit);
    onIntent<DraftDetailChannelToggled>(_onChannelToggled);
    onIntent<DraftDetailPlacementChanged>(_onPlacementChanged);
    onIntent<DraftDetailCaptionChanged>(_onCaptionChanged);
    onIntent<DraftDetailDownloadRequested>(_onDownload);
    onIntent<DraftDetailSaveRequested>(_onSave);
    onIntent<DraftDetailDeleteConfirmationRequested>(_onDeleteConfirmation);
    onIntent<DraftDetailDeleteRequested>(_onDelete);
    onIntent<DraftDetailEditGraphicRequested>(_onEditGraphic);
    onIntent<DraftDetailBackRequested>(_onBack);
  }

  @override
  void onArguments(Object arguments) {
    if (arguments is StudioDraftArgs && arguments.draft != null) {
      dispatch(InitDraftDetail(arguments.draft!));
    }
  }

  Future<void> _onInit(
    InitDraftDetail event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    emit(state.copyWith(data: DraftDetailData.fromDraft(event.draft)));
  }

  Future<void> _onChannelToggled(
    DraftDetailChannelToggled event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    final current = state.data ?? const DraftDetailData();
    final next = Set<DraftChannel>.from(current.channels);
    if (!next.add(event.channel)) {
      next.remove(event.channel);
    }
    emit(state.copyWith(data: current.copyWith(channels: next)));
  }

  Future<void> _onPlacementChanged(
    DraftDetailPlacementChanged event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    final current = state.data ?? const DraftDetailData();
    emit(state.copyWith(data: current.copyWith(placement: event.placement)));
  }

  Future<void> _onCaptionChanged(
    DraftDetailCaptionChanged event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    final current = state.data ?? const DraftDetailData();
    emit(state.copyWith(data: current.copyWith(caption: event.caption)));
  }

  Future<void> _onDownload(
    DraftDetailDownloadRequested event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    final current = state.data ?? const DraftDetailData();
    final bytes = current.draft?.image;
    if (bytes == null || current.isExporting) return;

    emit(
      state.copyWith(
        isLoading: true,
        data: current.copyWith(isExporting: true),
      ),
    );
    try {
      final isPng = bytes.length > 4 && bytes[0] == 0x89 && bytes[1] == 0x50;
      final format = isPng ? GraphicExportFormat.png : GraphicExportFormat.jpg;
      final saved = await _exporter.saveBytes(
        fileName: 'casacrew_bozza_${current.draft!.id}.${format.extension}',
        bytes: bytes,
        format: format,
      );
      if (saved) {
        _emitSnackBar(
          (l10n) => l10n.studioExportSuccess,
          style: SnackBarStyle.success,
        );
      }
    } catch (error) {
      logDiagnostic('DraftDetailDownloadRequested failure: $error');
      _emitSnackBar(
        (l10n) => l10n.studioExportError,
        style: SnackBarStyle.error,
      );
    } finally {
      final latest = state.data ?? const DraftDetailData();
      emit(
        state.copyWith(
          isLoading: false,
          data: latest.copyWith(isExporting: false),
        ),
      );
    }
  }

  Future<void> _onSave(
    DraftDetailSaveRequested event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    final current = state.data ?? const DraftDetailData();
    final draft = current.draft;
    if (draft == null || !current.canSave) return;

    final updated = draft.copyWith(
      caption: current.caption,
      channels: current.channels,
      placement: current.placement,
    );
    emit(
      state.copyWith(isLoading: true, data: current.copyWith(isSaving: true)),
    );
    final result = await _draftRepository.update(updated);
    final latest = state.data ?? current;
    switch (result) {
      case Success():
        emit(
          state.copyWith(
            isLoading: false,
            data: latest.copyWith(draft: updated, isSaving: false),
          ),
        );
        _emitSnackBar(
          (l10n) => l10n.studioSocialDraftSaved,
          style: SnackBarStyle.success,
        );
      case Failure(:final error):
        emit(
          state.copyWith(
            isLoading: false,
            data: latest.copyWith(isSaving: false),
          ),
        );
        _emitSnackBar(
          (l10n) =>
              error.message.isNotEmpty ? error.message : l10n.studioExportError,
          style: SnackBarStyle.error,
        );
    }
  }

  Future<void> _onDeleteConfirmation(
    DraftDetailDeleteConfirmationRequested event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    emitEvent(const ConfirmDeleteDraftDetailEffect());
  }

  Future<void> _onDelete(
    DraftDetailDeleteRequested event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    final id = state.data?.draft?.id;
    if (id == null || id.isEmpty) return;
    emit(state.copyWith(isLoading: true));
    final result = await _draftRepository.delete(id);
    emit(state.copyWith(isLoading: false));
    switch (result) {
      case Success():
        emitEvent(NavigationEffect.pop());
      case Failure(:final error):
        _emitSnackBar(
          (l10n) =>
              error.message.isNotEmpty ? error.message : l10n.bozzeErrorMessage,
          style: SnackBarStyle.error,
        );
    }
  }

  Future<void> _onEditGraphic(
    DraftDetailEditGraphicRequested event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    final draft = state.data?.draft;
    if (draft == null) return;
    emitEvent(
      NavigationEffect.go(
        HomeRoutingModule.studioNodeFor(draft.kind),
        extra: StudioDraftArgs(draft),
      ),
    );
  }

  Future<void> _onBack(
    DraftDetailBackRequested event,
    Emitter<UiState<DraftDetailData>> emit,
  ) async {
    emitEvent(NavigationEffect.pop());
  }

  void _emitSnackBar(
    String Function(HomeLocalizations l10n) resolver, {
    required SnackBarStyle style,
  }) {
    emitEvent(
      MessageEvent(
        ShowSnackBar(
          message: ResourceTextUiModel<HomeLocalizations>(resolver),
          style: style,
        ),
      ),
    );
  }
}
