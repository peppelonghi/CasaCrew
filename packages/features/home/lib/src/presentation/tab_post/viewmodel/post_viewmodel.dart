import 'dart:async';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import '../../../routing/home_coordinator.dart';
import '../../../routing/home_routing_module.dart';
import '../../studio_shared/graphic_draft_saver.dart';
import '../../studio_shared/graphic_l10n.dart';
import '../../studio_shared/graphic_template_style.dart';
import '../../studio_shared/signature_edit.dart';
import '../../studio_shared/studio_graphic_exporter.dart';
import '../event/post_event.dart';
import '../screen/post_graphic_spec.dart';
import '../uimodel/post_state.dart';

/// Tab Contenuti social: un post su un argomento ([DraftKind.topic]).
class PostViewModel extends BaseViewModel<UiState<PostData>, PostIntent> {
  final GraphicTemplateRepository _templateRepository;
  final DraftRepository _draftRepository;
  final SignatureRepository _signatureRepository;
  final HomeCoordinator? _coordinator;

  /// «Crea con l'AI»: scrive titolo, testo e didascalia (Gemini).
  final TopicPostRepository? _topicPosts;

  /// Per il tono di partenza di «Crea con l'AI»: quello del Marketing.
  final CrewRepository? _crewRepository;
  final GraphicDraftSaver _saver;
  StreamSubscription<Result<List<Draft>>>? _draftsSubscription;
  StreamSubscription<Result<DraftSignature?>>? _signatureSubscription;
  DraftSignature? _savedSignature;
  PendingProfileFields _pending = const PendingProfileFields();

  PostViewModel(
    ConnectivityService connectivityService,
    this._templateRepository,
    this._draftRepository,
    this._signatureRepository, [
    StudioGraphicExporter? exporter,
    this._coordinator,
    this._topicPosts,
    this._crewRepository,
  ]) : _saver = GraphicDraftSaver(
         _draftRepository,
         exporter ?? StudioGraphicExporter(),
       ),
       super(
         const UiState<PostData>(isLoading: false, data: PostData()),
         connectivityService,
       ) {
    dispatch(const InitPost());
  }

  PostData get _data => state.data ?? const PostData();

  @override
  void registerIntents() {
    onIntent<InitPost>(_onInit);
    onIntent<PostDraftIdsSynced>(_onDraftIdsSynced);
    onIntent<PostSignatureSynced>(_onSignatureSynced);
    onIntent<PostRefreshRequested>(_onRefreshRequested);
    onIntent<PostSectionChanged>(
      (e, emit) => _update(emit, _data.copyWith(selectedSection: e.section)),
    );
    onIntent<PostTopicChanged>(
      (e, emit) => _update(
        emit,
        _data.copyWith(topic: e.topic, title: e.title, body: e.body),
      ),
    );
    onIntent<PostWriteWithAiOpened>(_onWriteWithAiOpened);
    onIntent<PostWriteWithAiRequested>(_onWriteWithAiRequested);
    onIntent<PostCoverPhotoSelected>(
      (e, emit) => _update(emit, _data.copyWith(coverImageUrl: e.path)),
    );
    onIntent<PostCoverPhotoRemoved>(
      (e, emit) => _update(emit, _data.copyWith(clearCoverImage: true)),
    );
    onIntent<PostDemoDataRequested>(_onDemoDataRequested);
    onIntent<PostTemplateSelected>(
      (e, emit) => _update(emit, _data.copyWith(templateId: e.templateId)),
    );
    onIntent<PostLayoutChanged>(
      (e, emit) => _update(
        emit,
        _data.copyWith(graphicFormat: e.format, cropX: e.cropX, cropY: e.cropY),
      ),
    );
    onIntent<PostSignatureChanged>((e, emit) async {
      final switchedLogo =
          e.edit.logoUrl == null &&
              e.edit.logoOnDark != null &&
              _data.signature.logoUrl != null
          ? resolveProfileLogoForMode(
              _savedSignature,
              onDark: e.edit.logoOnDark!,
            )
          : null;
      var next = _data.signature.applying(e.edit);
      if (switchedLogo != null) {
        next = next.copyWith(logoUrl: switchedLogo);
      }
      await _signature(emit, next);
    });
    onIntent<PostPlatinumLogoRequested>((e, emit) async {
      final profileLogo = resolveProfileLogoForMode(
        _savedSignature,
        onDark: true,
      );
      if (profileLogo != null) {
        await _signature(
          emit,
          _data.signature.copyWith(logoUrl: profileLogo, logoOnDark: true),
        );
        return;
      }
      await _signature(emit, _data.signature.withPlatinumLogo());
    });
    onIntent<PostPortraitRemoved>(
      (e, emit) => _signature(emit, _data.signature.withoutPortrait()),
    );
    onIntent<PostPortraitRestored>((e, emit) async {
      final portrait = _savedSignature?.portraitUrl;
      if (portrait == null) return;
      await _signature(emit, _data.signature.copyWith(portraitUrl: portrait));
    });
    onIntent<PostLogoRemoved>(
      (e, emit) => _signature(emit, _data.signature.withoutLogo()),
    );
    onIntent<PostLogoRestored>((e, emit) async {
      final logo = resolveProfileLogoForMode(
        _savedSignature,
        onDark: _data.signature.logoOnDark ?? false,
      );
      if (logo == null) return;
      await _signature(emit, _data.signature.copyWith(logoUrl: logo));
    });
    onIntent<PostCreateSignatureRequested>((e, emit) async {
      final coordinator = _coordinator;
      if (coordinator == null) return;
      emitEvent(NavigationEffect.push(coordinator.getProfileDestination()));
    });
    onIntent<PostPortraitPositionReset>(
      (e, emit) => _signature(emit, _data.signature.withPortraitReset()),
    );
    onIntent<PostPrepareSocialPostRequested>(_onPrepareSocialPostRequested);
    onIntent<PostCopyPostDataRequested>(_onCopyPostDataRequested);
    onIntent<PostExportRequested>(_onExportRequested);
    onIntent<PostSaveDraftRequested>(_onSaveDraftRequested);
    onIntent<PostOpenDraftsRequested>(
      (e, emit) async =>
          emitEvent(NavigationEffect.go(HomeRoutingModule.draftNode)),
    );
    onIntent<PostOpenRequested>(_onOpenRequested);
    onIntent<PostOpenConfirmed>((e, emit) async => _open(e.draft));
  }

  Future<void> _update(Emitter<UiState<PostData>> emit, PostData data) async =>
      emit(state.copyWith(data: data));

  Future<void> _signature(
    Emitter<UiState<PostData>> emit,
    DraftSignature signature,
  ) => _update(emit, _data.copyWith(signature: signature));

  @override
  void onArguments(Object arguments) {
    if (arguments is StudioDraftArgs) {
      dispatch(PostOpenRequested(arguments.draft));
    }
  }

  /// Da Bozze. Se c'è un lavoro dell'utente (non i dati di prova) e si apre
  /// un'altra bozza o un nuovo post, prima si chiede conferma.
  Future<void> _onOpenRequested(
    PostOpenRequested event,
    Emitter<UiState<PostData>> emit,
  ) async {
    final draft = event.draft;
    if (draft != null && draft.kind != DraftKind.topic) {
      logDiagnostic('PostOpenRequested: bozza ${draft.kind.name} ignorata');
      return;
    }
    final sameDraft = draft != null && draft.id == _data.draft.id;
    if (!_data.isDemoData && !sameDraft) {
      emitEvent(ConfirmReplacePostEffect(draft));
      return;
    }
    _open(draft);
  }

  void _open(Draft? draft) => dispatch(
    draft != null ? InitPost(draft: draft) : const PostDemoDataRequested(),
  );

  Future<void> _onInit(InitPost event, Emitter<UiState<PostData>> emit) async {
    _draftsSubscription ??= _draftRepository.watchAll().listen((result) {
      if (result case Success(:final data)) {
        dispatch(PostDraftIdsSynced({for (final d in data) d.id}));
      }
    });
    _signatureSubscription ??= _signatureRepository
        .watch(DraftKind.topic)
        .listen((result) {
          if (result case Success(:final data)) {
            dispatch(PostSignatureSynced(data));
          }
        });
    var current = _data;
    if (event.draft != null) {
      current = PostData.fromDraft(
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
      current = current.copyWith(signature: resolved);
      emit(state.copyWith(data: current));
    }
    if (current.templates.isNotEmpty) return;

    final result = await _templateRepository.getTemplates();
    final latest = state.data ?? current;
    switch (result) {
      case Success(:final data):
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
    PostDraftIdsSynced event,
    Emitter<UiState<PostData>> emit,
  ) async {
    if (state.isLoading || !_data.isEditingExistingDraft) return;
    if (!event.existingIds.contains(_data.draft.id)) {
      emit(state.copyWith(data: _data.copyWith(resetDraftId: true)));
    }
  }

  Future<void> _onRefreshRequested(
    PostRefreshRequested event,
    Emitter<UiState<PostData>> emit,
  ) async {
    try {
      if (!_data.isEditingExistingDraft) return;
      if (await _draftRepository.refresh() is Failure<void>) return;
      final listResult = await _draftRepository.watchAll().first;
      if (listResult case Success(:final data)) {
        final id = _data.draft.id;
        if (id.isEmpty) return;
        final updated = data.where((d) => d.id == id).firstOrNull;
        if (updated == null) {
          emit(state.copyWith(data: _data.copyWith(resetDraftId: true)));
        } else if (updated != _data.draft) {
          emit(state.copyWith(data: _data.copyWith(draft: updated)));
        }
      }
    } finally {
      if (event.completer case final c? when !c.isCompleted) c.complete();
    }
  }

  Future<void> _onSignatureSynced(
    PostSignatureSynced event,
    Emitter<UiState<PostData>> emit,
  ) async {
    final previousSaved = _savedSignature;
    final hasSignature = hasConfiguredSignature(event.signature);
    _savedSignature = hasSignature ? event.signature : null;
    final hasProfilePortrait = _savedSignature?.portraitUrl != null;
    final hasProfileLogo =
        _savedSignature?.logoUrl != null ||
        _savedSignature?.logoDarkUrl != null;
    if (!hasSignature) {
      // Firma tolta dal Profilo: come nello Studio, i campi uguali alla firma
      // di prima si svuotano, quelli scritti a mano restano.
      final cleared = previousSaved == null
          ? _data.signature
          : syncSignatureWithProfile(
              current: _data.signature,
              previousProfile: previousSaved,
              nextProfile: const DraftSignature(),
            );
      _pending = const PendingProfileFields();
      if (cleared != _data.signature ||
          _data.hasSavedSignature ||
          _data.hasProfilePortrait ||
          _data.hasProfileLogo) {
        emit(
          state.copyWith(
            data: _data.copyWith(
              signature: cleared,
              hasSavedSignature: false,
              hasProfilePortrait: false,
              hasProfileLogo: false,
            ),
          ),
        );
      }
      return;
    }
    final currentSig = _data.signature;
    final keepsDraftSignature =
        _data.isEditingExistingDraft && hasConfiguredSignature(currentSig);
    if (keepsDraftSignature) {
      // Bozza già salvata aperta: come nello Studio, prima i campi del
      // Profilo in sospeso, poi i campi rimasti uguali al Profilo precedente
      // seguono quello nuovo; le personalizzazioni a mano restano.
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
          !_data.hasSavedSignature ||
          _data.hasProfilePortrait != hasProfilePortrait ||
          _data.hasProfileLogo != hasProfileLogo) {
        emit(
          state.copyWith(
            data: _data.copyWith(
              signature: resolved,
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
        !_data.hasSavedSignature ||
        _data.hasProfilePortrait != hasProfilePortrait ||
        _data.hasProfileLogo != hasProfileLogo) {
      emit(
        state.copyWith(
          data: _data.copyWith(
            signature: nextSignature,
            hasSavedSignature: true,
            hasProfilePortrait: hasProfilePortrait,
            hasProfileLogo: hasProfileLogo,
          ),
        ),
      );
    }
  }

  Future<void> _onDemoDataRequested(
    PostDemoDataRequested event,
    Emitter<UiState<PostData>> emit,
  ) async {
    var next = _data.copyWithDemoData();
    if (_savedSignature != null) {
      next = next.copyWith(signature: _savedSignature!);
    }
    emit(state.copyWith(data: next));
  }

  @override
  Future<void> close() async {
    await _draftsSubscription?.cancel();
    await _signatureSubscription?.cancel();
    return super.close();
  }

  Future<void> _onCopyPostDataRequested(
    PostCopyPostDataRequested event,
    Emitter<UiState<PostData>> emit,
  ) async {
    emitEvent(const CopyPostCaptionEffect());
    _snackBar((l10n) => l10n.studioPostDataCopied, SnackBarStyle.success);
  }

  /// Spec pronta per export o salvataggio, oppure null con il motivo già
  /// mostrato all'utente.
  Future<GraphicSpec?> _checkedSpec(GraphicCopy? copy) async {
    final current = _data;
    if (current.issues.isNotEmpty) {
      final issue = current.issues.first;
      _snackBar((l10n) => issue.label(l10n), SnackBarStyle.warning);
      return null;
    }
    final spec = postGraphicSpec(current, copy: copy);
    if (spec == null) return null;
    switch (await _saver.check(spec)) {
      case GraphicCheck.ok:
        return spec;
      case GraphicCheck.textTooLong:
        _snackBar((l10n) => l10n.studioErrTextTooLong, SnackBarStyle.warning);
      case GraphicCheck.signatureTooLong:
        _snackBar(
          (l10n) => l10n.postErrSignatureTooLong,
          SnackBarStyle.warning,
        );
      case GraphicCheck.fontUnavailable:
        _snackBar((l10n) => l10n.studioErrFontUnavailable, SnackBarStyle.error);
    }
    return null;
  }

  Future<void> _onExportRequested(
    PostExportRequested event,
    Emitter<UiState<PostData>> emit,
  ) async {
    if (_data.isExporting) return;
    final spec = await _checkedSpec(event.copy);
    if (spec == null) return;

    emit(
      state.copyWith(isLoading: true, data: _data.copyWith(isExporting: true)),
    );
    try {
      if (await _saver.export(spec, event.format)) {
        _snackBar((l10n) => l10n.studioExportSuccess, SnackBarStyle.success);
      }
    } catch (error) {
      logDiagnostic('PostExportRequested failure: $error');
      _snackBar((l10n) => l10n.studioExportError, SnackBarStyle.error);
    } finally {
      emit(
        state.copyWith(
          isLoading: false,
          data: _data.copyWith(isExporting: false),
        ),
      );
    }
  }

  Future<void> _onPrepareSocialPostRequested(
    PostPrepareSocialPostRequested event,
    Emitter<UiState<PostData>> emit,
  ) async {
    final saved = await _saveDraft(
      emit,
      caption: event.caption.isNotEmpty ? event.caption : _data.draft.caption,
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

  Future<void> _onSaveDraftRequested(
    PostSaveDraftRequested event,
    Emitter<UiState<PostData>> emit,
  ) => _saveDraft(
    emit,
    caption: event.caption,
    channels: event.channels,
    placement: event.placement,
    copy: event.copy,
  );

  Future<Draft?> _saveDraft(
    Emitter<UiState<PostData>> emit, {
    required String caption,
    Set<DraftChannel> channels = const {},
    SocialPublishType? placement,
    GraphicCopy? copy,
    bool emitSuccessSnackBar = true,
  }) async {
    if (_data.isSavingDraft) return null;
    if (_data.isDemoData) {
      _snackBar((l10n) => l10n.studioDemoDataNotSaved, SnackBarStyle.warning);
      return null;
    }
    final spec = await _checkedSpec(copy);
    if (spec == null) return null;

    emit(
      state.copyWith(
        isLoading: true,
        data: _data.copyWith(isSavingDraft: true),
      ),
    );
    try {
      final draftToSave = _data.draft.copyWith(
        signature: stripLocalSignatureMedia(
          _data.draft.signature,
          profile: _savedSignature,
        ),
      );
      final result = await _saver.save(
        draft: draftToSave,
        spec: spec,
        caption: keepCaption(_data.draft, caption),
        channels: channels,
        placement: placement,
      );
      switch (result) {
        case Success(data: final saved):
          final resolvedSaved = saved.copyWith(
            signature: resolveSignatureMediaFromProfile(
              saved.signature,
              _savedSignature,
            ),
          );
          emit(state.copyWith(data: _data.copyWith(draft: resolvedSaved)));
          if (emitSuccessSnackBar) {
            _snackBar(
              (l10n) => l10n.studioSocialDraftSaved,
              SnackBarStyle.success,
            );
          }
          return resolvedSaved;
        case Failure(:final error):
          _error(error.message);
          return null;
      }
    } catch (error) {
      logDiagnostic('PostSaveDraftRequested failure: $error');
      _error(null);
      return null;
    } finally {
      emit(
        state.copyWith(
          isLoading: false,
          data: _data.copyWith(isSavingDraft: false),
        ),
      );
    }
  }

  void _error(String? message) => emitEvent(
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

  void _snackBar(
    String Function(HomeLocalizations l10n) resolver,
    SnackBarStyle style,
  ) => emitEvent(
    MessageEvent(
      ShowSnackBar(
        message: ResourceTextUiModel<HomeLocalizations>(resolver),
        style: style,
      ),
    ),
  );

  /// Prepara il dialog: tono del Marketing e se ci sono testi da sostituire.
  Future<void> _onWriteWithAiOpened(
    PostWriteWithAiOpened e,
    Emitter<UiState<PostData>> emit,
  ) async {
    if (_data.isWritingWithAi) return;
    final crew = await _crewRepository?.watchAll().first;
    final tone =
        crew?.dataOrNull
            ?.where((m) => m.role == CrewRole.marketing)
            .firstOrNull
            ?.character ??
        Character.empathetic;
    final data = _data;
    logDiagnostic(
      'Crea con l\'AI: apro il dialog (argomento=${data.topic.name} '
      'tono di partenza=${tone.name})',
    );
    emitEvent(
      ShowWriteWithAiEffect(
        tone: tone,
        replacesTexts:
            data.title.trim().isNotEmpty ||
            data.body.trim().isNotEmpty ||
            data.draft.caption.trim().isNotEmpty,
      ),
    );
  }

  /// L'AI scrive per l'argomento selezionato: titolo e testo nell'editor
  /// (tagliati ai limiti della grafica), didascalia nella bozza. Il
  /// salvataggio la tiene ([keepCaption]).
  Future<void> _onWriteWithAiRequested(
    PostWriteWithAiRequested e,
    Emitter<UiState<PostData>> emit,
  ) async {
    final repository = _topicPosts;
    final brief = e.brief.trim();
    if (repository == null || brief.isEmpty || _data.isWritingWithAi) {
      logDiagnostic(
        'Crea con l\'AI ignorato: repository=${repository != null} '
        'brief vuoto=${brief.isEmpty} in corso=${_data.isWritingWithAi}',
      );
      return;
    }
    logDiagnostic(
      'Crea con l\'AI: argomento=${_data.topic.name} '
      'tono=${e.tone.name} brief="$brief"',
    );
    _update(emit, _data.copyWith(isWritingWithAi: true));
    final result = await repository.write(
      topic: _data.topic,
      brief: brief,
      tone: e.tone,
    );
    switch (result) {
      case Success(data: final post):
        final subject = post.toDraft().subject as TopicSubject;
        logDiagnostic(
          'Crea con l\'AI: ok, titolo="${subject.title}" '
          'didascalia=${post.caption.length} car. (in bozza)',
        );
        _update(
          emit,
          _data.copyWith(
            draft: _data.draft.copyWith(caption: post.caption),
            title: subject.title,
            body: subject.body ?? '',
            isWritingWithAi: false,
          ),
        );
        _snackBar((l10n) => l10n.postAiDone, SnackBarStyle.success);
      case Failure(:final error):
        logDiagnostic('Crea con l\'AI: errore', error: error.message);
        _update(emit, _data.copyWith(isWritingWithAi: false));
        _snackBar((l10n) => l10n.postAiError, SnackBarStyle.error);
    }
  }
}
