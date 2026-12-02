import 'dart:async';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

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
  final GraphicDraftSaver _saver;
  StreamSubscription<Result<List<Draft>>>? _draftsSubscription;
  StreamSubscription<Result<DraftSignature?>>? _signatureSubscription;
  DraftSignature? _savedSignature;

  PostViewModel(
    ConnectivityService connectivityService,
    this._templateRepository,
    this._draftRepository,
    this._signatureRepository, [
    StudioGraphicExporter? exporter,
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
    onIntent<PostSignatureChanged>(
      (e, emit) => _signature(emit, _data.signature.applying(e.edit)),
    );
    onIntent<PostPlatinumLogoRequested>(
      (e, emit) => _signature(emit, _data.signature.withPlatinumLogo()),
    );
    onIntent<PostPortraitRemoved>(
      (e, emit) => _signature(emit, _data.signature.withoutPortrait()),
    );
    onIntent<PostLogoRemoved>(
      (e, emit) => _signature(emit, _data.signature.withoutLogo()),
    );
    onIntent<PostPortraitPositionReset>(
      (e, emit) => _signature(emit, _data.signature.withPortraitReset()),
    );
    onIntent<PostPrepareSocialPostRequested>(
      (e, emit) async => emitEvent(const ShowPostComposerEffect()),
    );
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
      );
      if (_savedSignature != null) {
        current = current.copyWith(signature: _savedSignature!);
      }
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
    _savedSignature = event.signature;
    if (event.signature == null) return;
    final currentSig = _data.signature;
    final hasUnsavedSignatureEdits =
        currentSig != defaultPostSignature && currentSig != previousSaved;
    if (hasUnsavedSignatureEdits) return;
    emit(state.copyWith(data: _data.copyWith(signature: event.signature!)));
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
        _snackBar(
          (l10n) => l10n.studioErrFontUnavailable,
          SnackBarStyle.error,
        );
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

    emit(state.copyWith(isLoading: true, data: _data.copyWith(isExporting: true)));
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

  Future<void> _onSaveDraftRequested(
    PostSaveDraftRequested event,
    Emitter<UiState<PostData>> emit,
  ) async {
    if (_data.isSavingDraft) return;
    if (_data.isDemoData) {
      _snackBar((l10n) => l10n.studioDemoDataNotSaved, SnackBarStyle.warning);
      return;
    }
    final spec = await _checkedSpec(event.copy);
    if (spec == null) return;

    emit(
      state.copyWith(isLoading: true, data: _data.copyWith(isSavingDraft: true)),
    );
    try {
      final (result, sigResult) = await (
        _saver.save(
          draft: _data.draft,
          spec: spec,
          renderFormat: GraphicExportFormat.png,
          caption: event.caption,
          channels: event.channels,
          placement: event.placement,
        ),
        _signatureRepository.save(DraftKind.topic, _data.signature),
      ).wait;
      if (sigResult.isSuccess) {
        _savedSignature = _data.signature;
      }
      switch (result) {
        case Success(data: final saved):
          emit(state.copyWith(data: _data.copyWith(draft: saved)));
          _snackBar(
            (l10n) => l10n.studioSocialDraftSaved,
            SnackBarStyle.success,
          );
        case Failure(:final error):
          _error(error.message);
      }
    } catch (error) {
      logDiagnostic('PostSaveDraftRequested failure: $error');
      _error(null);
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
}
