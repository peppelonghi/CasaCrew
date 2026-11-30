import 'dart:async';
import 'dart:typed_data';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../event/studio_event.dart';
import '../screen/studio_graphic_spec.dart';
import '../uimodel/studio_state.dart';
import '../uimodel/graphic_template_style.dart';
import '../export/studio_graphic_exporter.dart';
import '../../../routing/home_routing_module.dart';

class StudioViewModel extends BaseViewModel<UiState<StudioData>, StudioIntent> {
  final ListingImportRepository _importRepository;
  final GraphicTemplateRepository _templateRepository;
  final DraftRepository _draftRepository;
  final StudioGraphicExporter _exporter;
  StreamSubscription<Result<List<Draft>>>? _draftsSubscription;

  StudioViewModel(
    ConnectivityService connectivityService,
    this._importRepository,
    this._templateRepository,
    this._draftRepository, [
    StudioGraphicExporter? exporter,
  ]) : _exporter = exporter ?? StudioGraphicExporter(),
       super(
         const UiState<StudioData>(isLoading: false, data: StudioData()),
         connectivityService,
       ) {
    dispatch(const InitStudio());
  }

  @override
  void registerIntents() {
    onIntent<InitStudio>(_onInit);
    onIntent<StudioDraftIdsSynced>(_onDraftIdsSynced);
    onIntent<StudioRefreshRequested>(_onRefreshRequested);
    onIntent<StudioListingUrlChanged>(_onListingUrlChanged);
    onIntent<StudioSyncChanged>(_onSyncChanged);
    onIntent<StudioSectionChanged>(_onSectionChanged);
    onIntent<StudioDemoDataRequested>(_onDemoDataRequested);
    onIntent<StudioImportRequested>(_onImportRequested);
    onIntent<StudioOpenListingRequested>(_onOpenListingRequested);
    onIntent<StudioCoverPhotoSelected>(_onCoverPhotoSelected);
    onIntent<StudioRefreshCoverPhotoRequested>(_onRefreshCoverPhotoRequested);
    onIntent<StudioFieldChanged>(_onFieldChanged);
    onIntent<StudioTemplateSelected>(_onTemplateSelected);
    onIntent<StudioPostOptionsChanged>(_onPostOptionsChanged);
    onIntent<StudioSignatureChanged>(_onSignatureChanged);
    onIntent<StudioDemoSignatureRequested>(_onDemoSignatureRequested);
    onIntent<StudioPortraitRemoved>(_onPortraitRemoved);
    onIntent<StudioLogoRemoved>(_onLogoRemoved);
    onIntent<StudioPortraitPositionReset>(_onPortraitPositionReset);
    onIntent<StudioPrepareSocialPostRequested>(_onPrepareSocialPostRequested);
    onIntent<StudioExportFormatChanged>(_onExportFormatChanged);
    onIntent<StudioExportRequested>(_onExportRequested);
    onIntent<StudioCopyPostDataRequested>(_onCopyPostDataRequested);
    onIntent<StudioSaveDraftRequested>(_onSaveDraftRequested);
  }

  @override
  void onArguments(Object arguments) {
    if (arguments is StudioDraftArgs) {
      if (arguments.draft != null) {
        dispatch(InitStudio(draft: arguments.draft));
      } else {
        dispatch(const StudioDemoDataRequested());
      }
    }
  }

  Future<void> _onInit(
    InitStudio event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    _draftsSubscription ??= _draftRepository.watchAll().listen((result) {
      if (result case Success(:final data)) {
        dispatch(StudioDraftIdsSynced({for (final d in data) d.id}));
      }
    });
    var current = state.data ?? const StudioData();
    if (event.draft != null) {
      current = StudioData.fromDraft(
        event.draft!,
        templates: current.templates,
        templatesFailed: current.templatesFailed,
      );
      emit(state.copyWith(data: current));
    }
    if (current.templates.isNotEmpty) return;

    final result = await _templateRepository.getTemplates();
    final latest = state.data ?? current;
    switch (result) {
      case Success(:final data):
        // Tiene la scelta se esiste ancora, altrimenti il primo disegnabile.
        final selected = data.any((t) => t.id == latest.templateId)
            ? latest.templateId
            : data.where(isTemplateRenderable).firstOrNull?.id ?? '';
        emit(
          state.copyWith(
            data: latest.copyWith(
              templates: data,
              templatesFailed: false,
              templateId: selected,
            ),
          ),
        );
      case Failure():
        emit(state.copyWith(data: latest.copyWith(templatesFailed: true)));
    }
  }

  Future<void> _onDraftIdsSynced(
    StudioDraftIdsSynced event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    if (state.isLoading || !current.isEditingExistingDraft) return;
    if (!event.existingIds.contains(current.draft.id)) {
      emit(state.copyWith(data: current.copyWith(resetDraftId: true)));
    }
  }

  Future<void> _onRefreshRequested(
    StudioRefreshRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    try {
      final current = state.data ?? const StudioData();
      if (!current.isEditingExistingDraft) return;
      final refreshResult = await _draftRepository.refresh();
      if (refreshResult is Failure<void>) return;
      final listResult = await _draftRepository.watchAll().first;
      if (listResult case Success(:final data)) {
        final latest = state.data ?? current;
        final draftId = latest.draft.id;
        if (draftId.isEmpty) return;
        final updated = data.where((d) => d.id == draftId).firstOrNull;
        if (updated == null) {
          emit(state.copyWith(data: latest.copyWith(resetDraftId: true)));
        } else if (updated != latest.draft) {
          emit(state.copyWith(data: latest.copyWith(draft: updated)));
        }
      }
    } finally {
      if (event.completer != null && !event.completer!.isCompleted) {
        event.completer!.complete();
      }
    }
  }

  @override
  Future<void> close() async {
    await _draftsSubscription?.cancel();
    return super.close();
  }

  Future<void> _onListingUrlChanged(
    StudioListingUrlChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(listingUrl: event.url)));
  }

  Future<void> _onSyncChanged(
    StudioSyncChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(syncWithTeam: event.enabled)));
  }

  Future<void> _onSectionChanged(
    StudioSectionChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(data: current.copyWith(selectedSection: event.section)),
    );
  }

  Future<void> _onTemplateSelected(
    StudioTemplateSelected event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(templateId: event.templateId)));
  }

  Future<void> _onPostOptionsChanged(
    StudioPostOptionsChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          postKind: event.postKind,
          openHouseDate: event.openHouseDate,
          openHouseStart: event.openHouseStart,
          openHouseEnd: event.openHouseEnd,
          soldInDays: _clamp(event.soldInDays, StudioFieldLimits.soldInDays),
          graphicFormat: event.graphicFormat,
          cropX: event.cropX,
          cropY: event.cropY,
          showPrice: event.showPrice,
          showFacts: event.showFacts,
        ),
      ),
    );
  }

  Future<void> _onSignatureChanged(
    StudioSignatureChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          brandName: _clamp(event.brandName, StudioFieldLimits.brandName),
          brandRole: _clamp(event.brandRole, StudioFieldLimits.brandRole),
          brandContact: _clamp(
            event.brandContact,
            StudioFieldLimits.brandContact,
          ),
          portraitUrl: event.portraitUrl,
          portraitScale: event.portraitScale,
          portraitX: event.portraitX,
          portraitY: event.portraitY,
          logoUrl: event.logoUrl,
          logoOnDark: event.logoOnDark,
        ),
      ),
    );
  }

  Future<void> _onDemoSignatureRequested(
    StudioDemoSignatureRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWithDemoSignature()));
  }

  Future<void> _onPortraitRemoved(
    StudioPortraitRemoved event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(clearPortrait: true)));
  }

  Future<void> _onLogoRemoved(
    StudioLogoRemoved event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(clearLogo: true)));
  }

  Future<void> _onPortraitPositionReset(
    StudioPortraitPositionReset event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    const defaults = StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          portraitScale: defaults.portraitScale,
          portraitX: defaults.portraitX,
          portraitY: defaults.portraitY,
        ),
      ),
    );
  }

  Future<void> _onPrepareSocialPostRequested(
    StudioPrepareSocialPostRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    emitEvent(const ShowSocialPostComposerEffect());
  }

  Future<void> _onCopyPostDataRequested(
    StudioCopyPostDataRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    emitEvent(const CopyPostDataToClipboardEffect());
  }

  Future<void> _onExportFormatChanged(
    StudioExportFormatChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(exportFormat: event.format)));
  }

  Future<void> _onExportRequested(
    StudioExportRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    if (current.isExporting) return;
    if (current.hasInvalidNumbers) {
      emitEvent(const ShowNumberValidationErrorEffect());
      return;
    }
    final validationError = current.postValidationError;
    if (validationError != null) {
      emitEvent(ShowPostValidationErrorEffect(validationError));
      return;
    }
    final spec = studioGraphicSpec(current, copy: event.copy);
    if (spec == null) return;

    emit(state.copyWith(isLoading: true, data: current.copyWith(isExporting: true)));
    try {
      final saved = await _exporter.exportAndSave(spec, current.exportFormat);
      if (saved) {
        emitEvent(const ShowExportFeedbackEffect(success: true));
      }
    } catch (error) {
      logDiagnostic('StudioExportRequested failure: $error');
      emitEvent(const ShowExportFeedbackEffect(success: false));
    } finally {
      final latest = state.data ?? const StudioData();
      emit(state.copyWith(isLoading: false, data: latest.copyWith(isExporting: false)));
    }
  }

  Future<void> _onSaveDraftRequested(
    StudioSaveDraftRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    if (current.isSavingDraft) return;
    if (current.isDemoData) {
      emitEvent(
        MessageEvent(
          ShowSnackBar(
            message: ResourceTextUiModel<HomeLocalizations>(
              (l10n) => l10n.studioDemoDataNotSaved,
            ),
            style: SnackBarStyle.warning,
          ),
        ),
      );
      return;
    }
    if (current.hasInvalidNumbers) {
      emitEvent(const ShowNumberValidationErrorEffect());
      return;
    }
    final validationError = current.postValidationError;
    if (validationError != null) {
      emitEvent(ShowPostValidationErrorEffect(validationError));
      return;
    }
    final spec = studioGraphicSpec(current, copy: event.copy);
    if (spec == null) return;

    emit(state.copyWith(isLoading: true, data: current.copyWith(isSavingDraft: true)));
    try {
      final bytes = await _exporter.render(spec, current.exportFormat);
      final draft = current.draft;
      if (current.isEditingExistingDraft) {
        final updatedDraft = draft.copyWith(
          image: bytes,
          caption: event.caption,
          format: _toDraftFormat(current.graphicFormat),
          channels: event.channels,
          placement: event.placement,
        );
        final result = await _draftRepository.update(updatedDraft);
        switch (result) {
          case Success():
            final latest = state.data ?? current;
            emit(state.copyWith(data: latest.copyWith(draft: updatedDraft)));
            _emitDraftSavedSuccess();
          case Failure(:final error):
            if (error is NotFoundError) {
              await _createDraft(current, event, bytes, emit);
            } else {
              _emitDraftSavedError(error.message);
            }
        }
      } else {
        await _createDraft(current, event, bytes, emit);
      }
    } catch (error) {
      logDiagnostic('StudioSaveDraftRequested failure: $error');
      _emitDraftSavedError(null);
    } finally {
      final latest = state.data ?? const StudioData();
      emit(
        state.copyWith(
          isLoading: false,
          data: latest.copyWith(isSavingDraft: false),
        ),
      );
    }
  }

  Future<void> _createDraft(
    StudioData current,
    StudioSaveDraftRequested event,
    Uint8List bytes,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final draft = current.draft;
    final result = await _draftRepository.create(
      image: bytes,
      caption: event.caption,
      format: _toDraftFormat(current.graphicFormat),
      channels: event.channels,
      placement: event.placement,
      title: draft.title,
      contract: draft.contract,
      city: draft.city,
      area: draft.area,
      sqm: draft.sqm,
      rooms: draft.rooms,
      baths: draft.baths,
      price: draft.price,
      pricePeriod: draft.pricePeriod,
      energyClass: draft.energyClass,
      referenceCode: draft.referenceCode,
      coverImageUrl: draft.coverImageUrl,
      importedSourceUrl: draft.importedSourceUrl,
      templateId: draft.templateId,
      cropX: draft.cropX,
      cropY: draft.cropY,
      showPrice: draft.showPrice,
      showFacts: draft.showFacts,
      postKind: draft.postKind,
      openHouseDate: draft.openHouseDate,
      openHouseStart: draft.openHouseStart,
      openHouseEnd: draft.openHouseEnd,
      soldInDays: draft.soldInDays,
      brandName: draft.brandName,
      brandRole: draft.brandRole,
      brandContact: draft.brandContact,
      portraitUrl: draft.portraitUrl,
      portraitScale: draft.portraitScale,
      portraitX: draft.portraitX,
      portraitY: draft.portraitY,
      logoUrl: draft.logoUrl,
      logoOnDark: draft.logoOnDark,
    );
    switch (result) {
      case Success(data: final created):
        final latest = state.data ?? current;
        final base = latest.draft;
        emit(
          state.copyWith(
            data: latest.copyWith(
              draft: Draft(
                id: created.id,
                caption: event.caption,
                format: _toDraftFormat(current.graphicFormat),
                channels: event.channels,
                placement: event.placement,
                image: bytes,
                title: base.title,
                contract: base.contract,
                city: base.city,
                area: base.area,
                sqm: base.sqm,
                rooms: base.rooms,
                baths: base.baths,
                price: base.price,
                pricePeriod: base.pricePeriod,
                energyClass: base.energyClass,
                referenceCode: base.referenceCode,
                coverImageUrl: base.coverImageUrl,
                importedSourceUrl: base.importedSourceUrl,
                templateId: base.templateId,
                cropX: base.cropX,
                cropY: base.cropY,
                showPrice: base.showPrice,
                showFacts: base.showFacts,
                postKind: base.postKind,
                openHouseDate: base.openHouseDate,
                openHouseStart: base.openHouseStart,
                openHouseEnd: base.openHouseEnd,
                soldInDays: base.soldInDays,
                brandName: base.brandName,
                brandRole: base.brandRole,
                brandContact: base.brandContact,
                portraitUrl: base.portraitUrl,
                portraitScale: base.portraitScale,
                portraitX: base.portraitX,
                portraitY: base.portraitY,
                logoUrl: base.logoUrl,
                logoOnDark: base.logoOnDark,
                editedAt: created.editedAt,
                syncState: created.syncState,
                syncIssueReason: created.syncIssueReason,
              ),
            ),
          ),
        );
        _emitDraftSavedSuccess();
      case Failure(:final error):
        _emitDraftSavedError(error.message);
    }
  }

  void _emitDraftSavedSuccess() {
    emitEvent(
      MessageEvent(
        ShowSnackBar(
          message: ResourceTextUiModel<HomeLocalizations>(
            (l10n) => l10n.studioSocialDraftSaved,
          ),
          style: SnackBarStyle.success,
        ),
      ),
    );
  }

  void _emitDraftSavedError(String? message) {
    emitEvent(
      MessageEvent(
        ShowSnackBar(
          message: message != null
              ? TextUiModel.fromValue(message)
              : ResourceTextUiModel<HomeLocalizations>(
                  (l10n) => l10n.studioExportError,
                ),
          style: SnackBarStyle.error,
        ),
      ),
    );
  }

  DraftFormat _toDraftFormat(GraphicFormat format) => switch (format) {
    GraphicFormat.square => DraftFormat.square,
    GraphicFormat.vertical => DraftFormat.vertical,
    GraphicFormat.story => DraftFormat.story,
  };

  Future<void> _onDemoDataRequested(
    StudioDemoDataRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWithDemoData()));
  }

  Future<void> _onImportRequested(
    StudioImportRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    if (!current.canImport) return;

    final requestId = current.importRequestId + 1;
    emit(state.copyWith(data: current.copyWith(importRequestId: requestId)));
    logDiagnostic('StudioImportRequested url=${current.listingUrl.trim()}');

    await networkAction(
      emit,
      action: () => _importRepository.importFromUrl(current.listingUrl.trim()),
      onSuccess: (listing) {
        final latest = state.data ?? const StudioData();
        if (requestId != latest.importRequestId) return;
        emit(
          state.copyWith(
            data: latest.copyWith(
              resetDraftId: true,
              title: listing.title,
              contract: listing.contract,
              city: listing.city,
              area: _clamp(listing.area, StudioFieldLimits.area),
              sqm: _clamp(listing.sqm, StudioFieldLimits.sqm),
              rooms: _clamp(listing.rooms, StudioFieldLimits.rooms),
              baths: _clamp(listing.baths, StudioFieldLimits.baths),
              price: _clamp(listing.price, StudioFieldLimits.price),
              pricePeriod: listing.pricePeriod,
              energyClass: _clamp(
                listing.energyClass,
                StudioFieldLimits.energyClass,
              ),
              referenceCode: _clamp(
                listing.referenceCode,
                StudioFieldLimits.referenceCode,
              ),
              coverImageUrl: listing.coverImageUrl,
              importedSourceUrl: listing.sourceUrl,
              importedAt: listing.importedAt,
              importWarnings: listing.warnings,
            ),
          ),
        );
      },
      onFailure: (error) {
        final latest = state.data ?? const StudioData();
        if (requestId != latest.importRequestId) return;
        logDiagnostic('StudioImportRequested failure: ${error.message}');
        emitEvent(
          MessageEvent(
            ShowSnackBar(
              message: TextUiModel.fromValue(error.message),
              style: SnackBarStyle.error,
            ),
          ),
        );
      },
    );
  }

  Future<void> _onOpenListingRequested(
    StudioOpenListingRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final url = state.data?.importedSourceUrl?.trim();
    if (url == null || url.isEmpty) return;
    emitEvent(NavigationEffect.external(url));
  }

  Future<void> _onCoverPhotoSelected(
    StudioCoverPhotoSelected event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(coverImageUrl: event.path)));
  }

  Future<void> _onRefreshCoverPhotoRequested(
    StudioRefreshCoverPhotoRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    final sourceUrl = current.importedSourceUrl?.trim();
    if (sourceUrl == null || sourceUrl.isEmpty) return;

    final requestId = current.importRequestId + 1;
    emit(state.copyWith(data: current.copyWith(importRequestId: requestId)));

    await networkAction(
      emit,
      action: () => _importRepository.importFromUrl(sourceUrl),
      onSuccess: (listing) {
        final latest = state.data ?? const StudioData();
        if (requestId != latest.importRequestId) return;
        emit(
          state.copyWith(
            data: latest.copyWith(
              coverImageUrl: listing.coverImageUrl,
              importedAt: listing.importedAt,
            ),
          ),
        );
      },
      onFailure: (error) {
        final latest = state.data ?? const StudioData();
        if (requestId != latest.importRequestId) return;
        emitEvent(
          MessageEvent(
            ShowSnackBar(
              message: TextUiModel.fromValue(error.message),
              style: SnackBarStyle.error,
            ),
          ),
        );
      },
    );
  }

  Future<void> _onFieldChanged(
    StudioFieldChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          title: event.title,
          contract: event.contract,
          city: event.city,
          area: _clamp(event.area, StudioFieldLimits.area),
          sqm: _clamp(event.sqm, StudioFieldLimits.sqm),
          rooms: _clamp(event.rooms, StudioFieldLimits.rooms),
          baths: _clamp(event.baths, StudioFieldLimits.baths),
          price: _clamp(event.price, StudioFieldLimits.price),
          pricePeriod: event.pricePeriod,
          energyClass: _clamp(event.energyClass, StudioFieldLimits.energyClass),
          referenceCode: _clamp(
            event.referenceCode,
            StudioFieldLimits.referenceCode,
          ),
        ),
      ),
    );
  }

  static String? _clamp(String? value, int max) {
    if (value == null || value.length <= max) return value;
    return value.substring(0, max);
  }
}
