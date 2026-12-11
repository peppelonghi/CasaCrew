import 'dart:async';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../event/studio_event.dart';
import '../screen/studio_graphic_spec.dart';
import '../uimodel/studio_enum_l10n.dart';
import '../uimodel/studio_state.dart';
import '../../studio_shared/graphic_draft_saver.dart';
import '../../studio_shared/graphic_template_style.dart';
import '../../studio_shared/signature_edit.dart';
import '../../studio_shared/studio_graphic_exporter.dart';
import '../../../routing/home_coordinator.dart';
import '../../../routing/home_routing_module.dart';

class StudioViewModel extends BaseViewModel<UiState<StudioData>, StudioIntent> {
  final ListingImportRepository _importRepository;
  final GraphicTemplateRepository _templateRepository;
  final DraftRepository _draftRepository;
  final SignatureRepository _signatureRepository;
  final HomeCoordinator? _coordinator;
  final GraphicDraftSaver _saver;
  StreamSubscription<Result<List<Draft>>>? _draftsSubscription;
  StreamSubscription<Result<DraftSignature?>>? _signatureSubscription;
  DraftSignature? _savedSignature;
  PendingProfileFields _pending = const PendingProfileFields();

  StudioViewModel(
    ConnectivityService connectivityService,
    this._importRepository,
    this._templateRepository,
    this._draftRepository,
    this._signatureRepository, [
    StudioGraphicExporter? exporter,
    this._coordinator,
  ]) : _saver = GraphicDraftSaver(
         _draftRepository,
         exporter ?? StudioGraphicExporter(),
       ),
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
    onIntent<StudioSignatureSynced>(_onSignatureSynced);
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
    onIntent<StudioCreateSignatureRequested>(_onCreateSignatureRequested);
    onIntent<StudioOtherPlatinumLogoRequested>(_onOtherPlatinumLogoRequested);
    onIntent<StudioPortraitRemoved>(_onPortraitRemoved);
    onIntent<StudioPortraitRestored>((e, emit) async {
      final portrait = _savedSignature?.portraitUrl;
      if (portrait == null) return;
      final current = state.data ?? const StudioData();
      emit(state.copyWith(data: current.copyWith(portraitUrl: portrait)));
    });
    onIntent<StudioLogoRemoved>(_onLogoRemoved);
    onIntent<StudioLogoRestored>((e, emit) async {
      final current = state.data ?? const StudioData();
      final logo = resolveProfileLogoForMode(
        _savedSignature,
        onDark: current.logoOnDark,
      );
      if (logo == null) return;
      emit(state.copyWith(data: current.copyWith(logoUrl: logo)));
    });
    onIntent<StudioPortraitPositionReset>(_onPortraitPositionReset);
    onIntent<StudioPrepareSocialPostRequested>(_onPrepareSocialPostRequested);
    onIntent<StudioExportFormatChanged>(_onExportFormatChanged);
    onIntent<StudioExportRequested>(_onExportRequested);
    onIntent<StudioCopyPostDataRequested>(_onCopyPostDataRequested);
    onIntent<StudioSaveDraftRequested>(_onSaveDraftRequested);
    onIntent<StudioOpenRequested>(_onOpenRequested);
    onIntent<StudioOpenConfirmed>(_onOpenConfirmed);
    onIntent<StudioOpenDraftsRequested>(_onOpenDraftsRequested);
  }

  @override
  void onArguments(Object arguments) {
    if (arguments is StudioDraftArgs) {
      logDiagnostic(
        'onArguments: draftId=${arguments.draft?.id}, importUrl=${arguments.importUrl}',
      );
      dispatch(
        StudioOpenRequested(arguments.draft, importUrl: arguments.importUrl),
      );
    }
  }

  /// Da Bozze o link condiviso. Se nello Studio c'è un lavoro dell'utente (non
  /// i dati di prova) e si apre un'altra bozza, un link o una nuova grafica,
  /// prima si chiede conferma: il lavoro corrente andrebbe perso.
  Future<void> _onOpenRequested(
    StudioOpenRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    final importUrl = event.importUrl?.trim();
    if (importUrl != null && importUrl.isNotEmpty) {
      final hasOngoingWork = !current.isDemoData || current.draft.id.isNotEmpty;
      logDiagnostic(
        'StudioOpenRequested(importUrl=$importUrl) '
        'hasOngoingWork=$hasOngoingWork isDemoData=${current.isDemoData} '
        'draftId=${current.draft.id}',
      );
      if (hasOngoingWork) {
        emitEvent(ConfirmReplaceWorkEffect(null, importUrl: importUrl));
        return;
      }
      await _startImport(importUrl, emit);
      return;
    }
    if (event.draft != null && event.draft!.kind != DraftKind.property) {
      // Le bozze argomento le apre Contenuti social.
      logDiagnostic(
        'StudioOpenRequested: bozza ${event.draft!.kind.name} '
        'ignorata',
      );
      return;
    }
    final sameDraft =
        event.draft != null && event.draft!.id == current.draft.id;
    if (!current.isDemoData && !sameDraft) {
      emitEvent(ConfirmReplaceWorkEffect(event.draft));
      return;
    }
    _open(event.draft);
  }

  Future<void> _onOpenConfirmed(
    StudioOpenConfirmed event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final importUrl = event.importUrl?.trim();
    if (importUrl != null && importUrl.isNotEmpty) {
      logDiagnostic('StudioOpenConfirmed(importUrl=$importUrl)');
      await _startImport(importUrl, emit);
      return;
    }
    _open(event.draft);
  }

  Future<void> _startImport(
    String url,
    Emitter<UiState<StudioData>> emit,
  ) async {
    logDiagnostic('_startImport url=$url');
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(listingUrl: url),
      ),
    );
    await _onImportRequested(const StudioImportRequested(), emit);
  }

  void _open(Draft? draft) {
    if (draft != null) {
      dispatch(InitStudio(draft: draft));
    } else {
      dispatch(const StudioDemoDataRequested());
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
    _signatureSubscription ??= _signatureRepository
        .watch(DraftKind.property)
        .listen((result) {
          if (result case Success(:final data)) {
            dispatch(StudioSignatureSynced(data));
          }
        });
    var current = state.data ?? const StudioData();
    if (event.draft != null) {
      current = StudioData.fromDraft(
        event.draft!,
        templates: current.templates,
        templatesFailed: current.templatesFailed,
        hasSavedSignature: hasConfiguredSignature(_savedSignature),
        hasProfilePortrait: _savedSignature?.portraitUrl != null,
        hasProfileLogo:
            _savedSignature?.logoUrl != null ||
            _savedSignature?.logoDarkUrl != null,
      );
      final rawSig = event.draft!.signature;
      _pending = PendingProfileFields.of(rawSig, _savedSignature);
      final resolved = hasConfiguredSignature(rawSig)
          ? resolveSignatureMediaFromProfile(rawSig, _savedSignature)
          : (_savedSignature ?? const DraftSignature());
      current = current.copyWith(
        draft: current.draft.copyWith(signature: resolved),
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
    await _signatureSubscription?.cancel();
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
    final switchedLogo =
        event.logoUrl == null &&
            event.logoOnDark != null &&
            current.logoUrl != null
        ? resolveProfileLogoForMode(_savedSignature, onDark: event.logoOnDark!)
        : null;
    _emitSignature(
      emit,
      current.draft.signature.applying(
        SignatureEdit(
          name: event.brandName,
          role: event.brandRole,
          contact: event.brandContact,
          portraitUrl: event.portraitUrl,
          portraitScale: event.portraitScale,
          portraitX: event.portraitX,
          portraitY: event.portraitY,
          logoUrl: event.logoUrl ?? switchedLogo,
          logoOnDark: event.logoOnDark,
        ),
      ),
    );
  }

  Future<void> _onSignatureSynced(
    StudioSignatureSynced event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final previousSaved = _savedSignature;
    final hasSignature = hasConfiguredSignature(event.signature);
    _savedSignature = hasSignature ? event.signature : null;
    final hasProfilePortrait = _savedSignature?.portraitUrl != null;
    final hasProfileLogo =
        _savedSignature?.logoUrl != null ||
        _savedSignature?.logoDarkUrl != null;
    final current = state.data ?? const StudioData();
    if (!hasSignature) {
      // Firma tolta dal Profilo: i campi della grafica uguali alla firma di
      // prima si svuotano, quelli scritti a mano restano.
      final cleared = previousSaved == null
          ? current.draft.signature
          : syncSignatureWithProfile(
              current: current.draft.signature,
              previousProfile: previousSaved,
              nextProfile: const DraftSignature(),
            );
      _pending = const PendingProfileFields();
      if (cleared != current.draft.signature ||
          current.hasSavedSignature ||
          current.hasProfilePortrait ||
          current.hasProfileLogo) {
        emit(
          state.copyWith(
            data: current.copyWith(
              draft: current.draft.copyWith(signature: cleared),
              hasSavedSignature: false,
              hasProfilePortrait: false,
              hasProfileLogo: false,
            ),
          ),
        );
      }
      return;
    }
    final currentSig = current.draft.signature;
    final keepsDraftSignature =
        current.isEditingExistingDraft && hasConfiguredSignature(currentSig);
    if (keepsDraftSignature) {
      // Bozza già salvata aperta nello Studio. Prima si completano i campi
      // del Profilo rimasti in sospeso (bozza aperta prima che il Profilo
      // fosse caricato); poi, come per le grafiche nuove, i campi rimasti
      // uguali al Profilo precedente seguono quello nuovo, mentre le
      // personalizzazioni fatte a mano sulla bozza restano.
      final withPending = _pending.applyTo(currentSig, _savedSignature);
      final resolved = previousSaved == null
          ? withPending
          : syncSignatureWithProfile(
              current: withPending,
              previousProfile: previousSaved,
              nextProfile: event.signature!,
            );
      _pending = const PendingProfileFields();
      if (resolved != currentSig ||
          !current.hasSavedSignature ||
          current.hasProfilePortrait != hasProfilePortrait ||
          current.hasProfileLogo != hasProfileLogo) {
        emit(
          state.copyWith(
            data: current.copyWith(
              draft: current.draft.copyWith(signature: resolved),
              hasSavedSignature: true,
              hasProfilePortrait: hasProfilePortrait,
              hasProfileLogo: hasProfileLogo,
            ),
          ),
        );
      }
      return;
    }
    final nextSignature = syncSignatureWithProfile(
      current: currentSig,
      previousProfile: previousSaved,
      nextProfile: event.signature!,
    );
    if (nextSignature != currentSig ||
        !current.hasSavedSignature ||
        current.hasProfilePortrait != hasProfilePortrait ||
        current.hasProfileLogo != hasProfileLogo) {
      emit(
        state.copyWith(
          data: current.copyWith(
            draft: current.draft.copyWith(signature: nextSignature),
            hasSavedSignature: true,
            hasProfilePortrait: hasProfilePortrait,
            hasProfileLogo: hasProfileLogo,
          ),
        ),
      );
    }
  }

  Future<void> _onCreateSignatureRequested(
    StudioCreateSignatureRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final coordinator = _coordinator;
    if (coordinator == null) return;
    emitEvent(NavigationEffect.push(coordinator.getProfileDestination()));
  }

  Future<void> _onOtherPlatinumLogoRequested(
    StudioOtherPlatinumLogoRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    final nextOnDark = !current.logoOnDark;
    final profileLogo = resolveProfileLogoForMode(
      _savedSignature,
      onDark: nextOnDark,
    );
    if (profileLogo != null) {
      emit(
        state.copyWith(
          data: current.copyWith(logoUrl: profileLogo, logoOnDark: nextOnDark),
        ),
      );
      return;
    }
    emit(state.copyWith(data: current.copyWithOtherPlatinumLogo()));
  }

  Future<void> _onPortraitRemoved(
    StudioPortraitRemoved event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    _emitSignature(emit, current.draft.signature.withoutPortrait());
  }

  Future<void> _onLogoRemoved(
    StudioLogoRemoved event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    _emitSignature(emit, current.draft.signature.withoutLogo());
  }

  Future<void> _onPortraitPositionReset(
    StudioPortraitPositionReset event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    _emitSignature(emit, current.draft.signature.withPortraitReset());
  }

  void _emitSignature(
    Emitter<UiState<StudioData>> emit,
    DraftSignature signature,
  ) {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          draft: current.draft.copyWith(signature: signature),
        ),
      ),
    );
  }

  Future<void> _onPrepareSocialPostRequested(
    StudioPrepareSocialPostRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    final saved = await _saveDraft(
      emit,
      caption: event.caption.isNotEmpty
          ? event.caption
          : current.draft.caption,
      copy: event.copy,
      emitSuccessSnackBar: false,
    );
    if (saved == null) return;
    emitEvent(
      NavigationEffect.push(
        HomeRoutingModule.draftDetailNode,
        extra: StudioDraftArgs(saved),
      ),
    );
  }

  Future<void> _onCopyPostDataRequested(
    StudioCopyPostDataRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    emitEvent(const CopyPostDataToClipboardEffect());
    _emitSnackBar(
      (l10n) => l10n.studioPostDataCopied,
      style: SnackBarStyle.success,
    );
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
    if (!_validateBeforeRender(current)) return;
    final spec = studioGraphicSpec(current, copy: event.copy);
    if (spec == null) return;
    if (!await _textFits(spec)) return;

    emit(
      state.copyWith(
        isLoading: true,
        data: current.copyWith(isExporting: true),
      ),
    );
    try {
      final saved = await _saver.export(
        spec,
        event.format ?? current.exportFormat,
      );
      if (saved) {
        _emitSnackBar(
          (l10n) => l10n.studioExportSuccess,
          style: SnackBarStyle.success,
        );
      }
    } catch (error) {
      logDiagnostic('StudioExportRequested failure: $error');
      _emitSnackBar(
        (l10n) => l10n.studioExportError,
        style: SnackBarStyle.error,
      );
    } finally {
      final latest = state.data ?? const StudioData();
      emit(
        state.copyWith(
          isLoading: false,
          data: latest.copyWith(isExporting: false),
        ),
      );
    }
  }

  Future<void> _onSaveDraftRequested(
    StudioSaveDraftRequested event,
    Emitter<UiState<StudioData>> emit,
  ) => _saveDraft(
    emit,
    caption: event.caption,
    channels: event.channels,
    placement: event.placement,
    copy: event.copy,
  );

  Future<Draft?> _saveDraft(
    Emitter<UiState<StudioData>> emit, {
    required String caption,
    Set<DraftChannel> channels = const {},
    SocialPublishType? placement,
    GraphicCopy? copy,
    bool emitSuccessSnackBar = true,
  }) async {
    final current = state.data ?? const StudioData();
    if (current.isSavingDraft) return null;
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
      return null;
    }
    if (!_validateBeforeRender(current)) return null;
    final spec = studioGraphicSpec(current, copy: copy);
    if (spec == null) return null;
    if (!await _textFits(spec)) return null;

    emit(
      state.copyWith(
        isLoading: true,
        data: current.copyWith(isSavingDraft: true),
      ),
    );
    try {
      final draftToSave = current.draft.copyWith(
        signature: stripLocalSignatureMedia(
          current.draft.signature,
          profile: _savedSignature,
        ),
      );
      final result = await _saver.save(
        draft: draftToSave,
        spec: spec,
        caption: keepCaption(current.draft, caption),
        channels: channels,
        placement: placement,
      );
      switch (result) {
        case Success(data: final saved):
          final latest = state.data ?? current;
          final resolvedSaved = saved.copyWith(
            signature: resolveSignatureMediaFromProfile(
              saved.signature,
              _savedSignature,
            ),
          );
          emit(state.copyWith(data: latest.copyWith(draft: resolvedSaved)));
          if (emitSuccessSnackBar) {
            _emitDraftSavedSuccess();
          }
          return resolvedSaved;
        case Failure(:final error):
          _emitDraftSavedError(error.message);
          return null;
      }
    } catch (error) {
      logDiagnostic('StudioSaveDraftRequested failure: $error');
      _emitDraftSavedError(null);
      return null;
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

  Future<void> _onDemoDataRequested(
    StudioDemoDataRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    var next = current.copyWithDemoData();
    if (_savedSignature != null) {
      next = next.copyWith(
        draft: next.draft.copyWith(signature: _savedSignature!),
      );
    }
    emit(state.copyWith(data: next));
  }

  Future<void> _onOpenDraftsRequested(
    StudioOpenDraftsRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    emitEvent(NavigationEffect.go(HomeRoutingModule.draftNode));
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
    final nextContract = event.contract ?? current.contract;
    final clearOpenHouseOnRent =
        nextContract == ListingContract.rent &&
        current.postKind == PostKind.openHouse;
    emit(
      state.copyWith(
        data: current.copyWith(
          title: event.title,
          contract: event.contract,
          postKind: clearOpenHouseOnRent ? PostKind.newListing : null,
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

  bool _validateBeforeRender(StudioData current) {
    if (current.hasInvalidNumbers) {
      _emitSnackBar(
        (l10n) => l10n.studioErrNumbersSummary,
        style: SnackBarStyle.warning,
      );
      return false;
    }
    if (current.issues.isNotEmpty) {
      final issue = current.issues.first;
      _emitSnackBar((l10n) => issue.label(l10n), style: SnackBarStyle.warning);
      return false;
    }
    return true;
  }

  /// Come la vecchia app: si misura solo con il font del template caricato,
  /// e un testo che non sta blocca export e salvataggio.
  Future<bool> _textFits(GraphicSpec spec) async {
    switch (await _saver.check(spec)) {
      case GraphicCheck.ok:
        return true;
      case GraphicCheck.textTooLong || GraphicCheck.signatureTooLong:
        _emitSnackBar(
          (l10n) => l10n.studioErrTextTooLong,
          style: SnackBarStyle.warning,
        );
      case GraphicCheck.fontUnavailable:
        _emitSnackBar(
          (l10n) => l10n.studioErrFontUnavailable,
          style: SnackBarStyle.error,
        );
    }
    return false;
  }

  static String? _clamp(String? value, int max) {
    if (value == null || value.length <= max) return value;
    return value.substring(0, max);
  }
}
