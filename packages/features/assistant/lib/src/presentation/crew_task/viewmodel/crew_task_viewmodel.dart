import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import '../../../routing/crew_args.dart';
import '../event/crew_task_event.dart';
import '../uimodel/crew_task_state.dart';
import '../../../domain/domain.dart';

/// ViewModel della schermata Attività: raccoglie gli input, crea il comando
/// e lo fa eseguire.
///
/// 1. [onArguments] riceve [CrewTaskArgs] e lancia [InitCrewTask].
/// 2. `_onInit` carica il membro (tono di partenza) da [CrewRepository] e gli
///    immobili delle bozze da [DraftRepository].
/// 3. `_generate`: [CrewTask.of] (Factory) crea il comando,
///    [CrewTaskRunner.run] (Registry) lo esegue con il generator giusto
///    (Strategy), il [GeneratedText] finisce nello stato.
/// 4. Copia: emette [CrewTaskCopyEffect], la View scrive negli appunti.
class CrewTaskViewModel
    extends BaseViewModel<UiState<CrewTaskData>, CrewTaskIntent> {
  CrewTaskViewModel(
    this._crewRepository,
    this._draftRepository,
    this._runner,
    ConnectivityService connectivityService,
  ) : super(const UiState<CrewTaskData>(data: CrewTaskData()), connectivityService);

  final CrewRepository _crewRepository;
  final DraftRepository _draftRepository;
  final CrewTaskRunner _runner;

  CrewTaskData get _data => state.data ?? const CrewTaskData();

  void _update(Emitter<UiState<CrewTaskData>> emit, CrewTaskData data) {
    if (!emit.isDone) emit(state.copyWith(data: data));
  }

  @override
  void onArguments(Object arguments) {
    if (arguments is CrewTaskArgs) {
      dispatch(InitCrewTask(arguments.role, arguments.kind));
    }
  }

  @override
  void registerIntents() {
    onIntent<InitCrewTask>(_onInit);
    onIntent<CrewTaskPropertySelected>(
      (e, emit) => _update(emit, _data.copyWith(selectedProperty: e.index)),
    );
    onIntent<CrewTaskClientChanged>(
      (e, emit) => _update(emit, _data.copyWith(clientName: e.value, clientError: false)),
    );
    onIntent<CrewTaskToneChanged>(_onToneChanged);
    // Cambiare fonte non rigenera da solo: con l'AI si spenderebbe senza
    // che il consulente l'abbia chiesto. Si applica al prossimo "Rigenera".
    onIntent<CrewTaskSourceChanged>(
      (e, emit) => _update(emit, _data.copyWith(source: e.source)),
    );
    onIntent<CrewTaskGenerateRequested>((_, emit) => _generate(emit));
    onIntent<CrewTaskTextChanged>(_onTextChanged);
    onIntent<CrewTaskCopyRequested>(_onCopy);
    onIntent<CrewTaskBackRequested>((_, _) => emitNavigation(NavigationEffect.pop()));
  }

  /// Carica membro e immobili una volta (`.first`): la schermata vive poco e
  /// non deve inseguire modifiche fatte altrove.
  Future<void> _onInit(InitCrewTask e, Emitter<UiState<CrewTaskData>> emit) async {
    _update(emit, _data.copyWith(kind: e.kind));

    final crew = await _crewRepository.watchAll().first;
    final member = crew.dataOrNull?.where((m) => m.role == e.role).firstOrNull;
    if (member != null) {
      _update(emit, _data.copyWith(member: member, tone: member.character));
    }

    final drafts = await _draftRepository.watchAll().first;
    drafts.fold(
      (list) {
        final properties = [
          for (final d in list)
            if (d.subject case final PropertySubject p)
              CrewTaskProperty(draftId: d.id, property: p),
        ];
        _update(
          emit,
          _data.copyWith(
            properties: properties,
            selectedProperty: 0,
            propertiesStatus: properties.isEmpty
                ? CrewTaskPropertiesStatus.empty
                : CrewTaskPropertiesStatus.list,
          ),
        );
      },
      (_) => _update(
        emit,
        _data.copyWith(propertiesStatus: CrewTaskPropertiesStatus.error),
      ),
    );
  }

  Future<void> _onToneChanged(
    CrewTaskToneChanged e,
    Emitter<UiState<CrewTaskData>> emit,
  ) async {
    _update(emit, _data.copyWith(tone: e.tone));
    // Solo da modello: è gratis e immediato. Con l'AI decide il consulente.
    if (_data.result != null && _data.source == TextOrigin.template) {
      await _generate(emit);
    }
  }

  /// Prepara il testo. Non parte senza immobili o mentre sta già generando;
  /// se manca il nome del cliente segna l'errore sul campo. A ogni testo
  /// nuovo incrementa `textRevision`, così il campo di testo si riallinea.
  Future<void> _generate(Emitter<UiState<CrewTaskData>> emit) async {
    final data = _data;
    final kind = data.kind;
    final member = data.member;
    if (kind == null || member == null || !data.canGenerate) return;
    if (data.needsClient && data.clientName.trim().isEmpty) {
      _update(emit, data.copyWith(clientError: true));
      return;
    }

    _update(emit, data.copyWith(isGenerating: true));
    final task = CrewTask.of(
      kind,
      draftId: data.properties[data.selectedProperty].draftId,
      property: data.properties[data.selectedProperty].property,
      tone: data.tone,
      clientName: data.clientName.trim(),
    );
    final result = await _runner.run(task, member, source: data.source);
    result.fold(
      (text) => _update(
        emit,
        _data.copyWith(
          isGenerating: false,
          result: text,
          textRevision: _data.textRevision + 1,
        ),
      ),
      (_) {
        _update(emit, _data.copyWith(isGenerating: false));
        _snackBar((l10n) => l10n.crewTaskError, SnackBarStyle.error);
      },
    );
  }

  void _onTextChanged(CrewTaskTextChanged e, Emitter<UiState<CrewTaskData>> emit) {
    final result = _data.result;
    if (result == null) return;
    _update(
      emit,
      _data.copyWith(result: GeneratedText(text: e.value, origin: result.origin)),
    );
  }

  void _onCopy(CrewTaskCopyRequested e, Emitter<UiState<CrewTaskData>> emit) {
    final text = _data.result?.text.trim() ?? '';
    if (text.isEmpty) return;
    emitEvent(CrewTaskCopyEffect(text));
    _snackBar((l10n) => l10n.crewTaskCopied, SnackBarStyle.success);
  }

  void _snackBar(
    String Function(AssistantLocalizations l10n) resolver,
    SnackBarStyle style,
  ) => emitEvent(
    MessageEvent(
      ShowSnackBar(
        message: ResourceTextUiModel<AssistantLocalizations>(resolver),
        style: style,
      ),
    ),
  );
}
