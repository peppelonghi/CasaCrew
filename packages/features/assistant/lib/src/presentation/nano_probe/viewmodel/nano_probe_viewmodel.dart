import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import 'package:casacrew_on_device_ai/casacrew_on_device_ai.dart';
import '../nano_prompts.dart';
import '../event/nano_probe_event.dart';
import '../uimodel/nano_probe_state.dart';
import '../../../domain/domain.dart';

/// Prova di Gemini Nano: stato sul dispositivo; le funzioni che oggi fa
/// Gemini cloud a confronto con Nano (i testi su un immobile di
/// `write-property-text`, anche col modello, e il post su un argomento di
/// `write-topic-post`); classificazione delle frasi di Platinotto.
class NanoProbeViewModel
    extends BaseViewModel<UiState<NanoProbeData>, NanoProbeIntent> {
  NanoProbeViewModel(
    this._nano,
    this._drafts,
    this._crew,
    this._runner,
    this._topicPosts,
  ) : super(const UiState<NanoProbeData>(data: NanoProbeData())) {
    dispatch(const InitNanoProbe());
  }

  final OnDeviceModel _nano;
  final DraftRepository _drafts;
  final CrewRepository _crew;
  final CrewTaskRunner _runner;
  final TopicPostRepository _topicPosts;

  static const _interpreter = RuleBasedPlatinottoInterpreter();

  /// Se la squadra non ha il ruolo dell'attività, si usa questo profilo
  /// (gli stessi della squadra di partenza).
  static const _fallbackMembers = {
    CrewRole.marketing: CrewMember(
      role: CrewRole.marketing,
      name: 'Mia',
      character: Character.brilliant,
    ),
    CrewRole.clients: CrewMember(
      role: CrewRole.clients,
      name: 'Leo',
      character: Character.empathetic,
    ),
    CrewRole.visits: CrewMember(
      role: CrewRole.visits,
      name: 'Nico',
      character: Character.precise,
    ),
  };

  NanoProbeData get _data => state.data ?? const NanoProbeData();

  void _update(Emitter<UiState<NanoProbeData>> emit, NanoProbeData data) {
    if (!emit.isDone) emit(state.copyWith(data: data));
  }

  @override
  void registerIntents() {
    onIntent<InitNanoProbe>(_onInit);
    onIntent<NanoDownloadRequested>(_onDownload);
    onIntent<NanoStatusRefreshRequested>(_onRefreshStatus);
    onIntent<NanoPropertySelected>(
      (e, emit) => _update(
        emit,
        _data.copyWith(selected: e.index, posts: const {}, expanded: const {}),
      ),
    );
    onIntent<NanoToneChanged>(
      (e, emit) => _update(
        emit,
        _data.copyWith(
          tone: e.tone,
          posts: const {},
          expanded: const {},
          topicPosts: const {},
          topicExpanded: const {},
        ),
      ),
    );
    onIntent<NanoTaskChanged>(
      (e, emit) => _update(
        emit,
        _data.copyWith(kind: e.kind, posts: const {}, expanded: const {}),
      ),
    );
    onIntent<NanoClientNameChanged>(
      (e, emit) => _update(emit, _data.copyWith(clientName: e.name)),
    );
    onIntent<NanoTopicChanged>(
      (e, emit) => _update(
        emit,
        _data.copyWith(
          topic: e.topic,
          topicPosts: const {},
          topicExpanded: const {},
        ),
      ),
    );
    onIntent<NanoBriefChanged>(
      (e, emit) => _update(emit, _data.copyWith(brief: e.brief)),
    );
    onIntent<NanoTopicPostToggled>((e, emit) {
      final expanded = {..._data.topicExpanded};
      if (!expanded.remove(e.source)) expanded.add(e.source);
      _update(emit, _data.copyWith(topicExpanded: expanded));
    });
    onIntent<NanoTopicPostRequested>(_onTopicPost);
    onIntent<NanoTabChanged>(
      (e, emit) => _update(emit, _data.copyWith(tab: e.tab)),
    );
    onIntent<NanoPostToggled>((e, emit) {
      final expanded = {..._data.expanded};
      if (!expanded.remove(e.source)) expanded.add(e.source);
      _update(emit, _data.copyWith(expanded: expanded));
    });
    onIntent<NanoPostRequested>(_onPost);
    onIntent<NanoClassifyRequested>(_onClassify);
    onIntent<NanoProbeBackRequested>(
      (_, _) => emitNavigation(NavigationEffect.pop()),
    );
  }

  Future<void> _onInit(
    InitNanoProbe e,
    Emitter<UiState<NanoProbeData>> emit,
  ) async {
    final device = await _nano.device();
    final status = await _nano.status();
    logDiagnostic(
      'device=${device.label} emulatore=${device.isEmulator} '
      'status=${status.name}',
    );
    final drafts = await _drafts.watchAll().first;
    final crew = await _crew.watchAll().first;
    final marketing = crew.dataOrNull
        ?.where((m) => m.role == CrewRole.marketing)
        .firstOrNull;
    _update(
      emit,
      _data.copyWith(
        device: device,
        status: status,
        tone: marketing?.character,
        properties: [
          for (final d in drafts.dataOrNull ?? const <Draft>[])
            ?PlatinottoProperty.fromDraft(d),
        ],
        // L'interprete locale è immediato: le frasi si vedono subito.
        rows: [
          for (final s in NanoPrompts.sentences)
            NanoClassRow(
              sentence: s,
              local: NanoPrompts.localLabel(_interpreter.interpret(s)),
            ),
        ],
      ),
    );
  }

  /// Ascolta gli eventi del download e li mette nello stato; alla fine
  /// ricontrolla lo stato di Nano.
  Future<void> _onDownload(
    NanoDownloadRequested e,
    Emitter<UiState<NanoProbeData>> emit,
  ) async {
    if (_data.download?.isRunning == true) return;
    final startedAt = DateTime.now();
    _update(
      emit,
      _data.copyWith(
        download: () => NanoDownload(
          phase: OnDeviceDownloadPhase.started,
          startedAt: startedAt,
          updatedAt: startedAt,
        ),
      ),
    );
    await emit.onEach<OnDeviceDownloadEvent>(
      _nano.download(),
      onData: (event) {
        final current = _data.download;
        _update(
          emit,
          _data.copyWith(
            download: () => NanoDownload(
              phase: event.phase,
              bytes: event.bytes ?? current?.bytes ?? 0,
              startedAt: current?.startedAt ?? startedAt,
              updatedAt: DateTime.now(),
              error: event.error,
            ),
          ),
        );
      },
    );
    if (emit.isDone) return;
    final download = _data.download;
    logDiagnostic(
      'download: ${download?.phase.name} ${download?.bytes ?? 0} byte '
      'in ${DateTime.now().difference(startedAt).inSeconds} s',
    );
    final status = await _nano.status();
    _update(emit, _data.copyWith(status: status));
  }

  Future<void> _onRefreshStatus(
    NanoStatusRefreshRequested e,
    Emitter<UiState<NanoProbeData>> emit,
  ) async {
    _update(emit, _data.copyWith(isCheckingStatus: true));
    final status = await _nano.status();
    logDiagnostic('status: ${status.name}');
    _update(emit, _data.copyWith(status: status, isCheckingStatus: false));
  }

  Future<void> _onPost(
    NanoPostRequested e,
    Emitter<UiState<NanoProbeData>> emit,
  ) async {
    final property = _data.property;
    if (property == null || _data.isWorking) return;
    _update(
      emit,
      _data.copyWith(isWorking: true, posts: const {}, expanded: const {}),
    );

    final kind = _data.kind;
    final crew = await _crew.watchAll().first;
    final member = crew.dataOrNull
            ?.where((m) => m.role == kind.role)
            .firstOrNull ??
        _fallbackMembers[kind.role]!;
    final tone = _data.tone;
    final clientName = _data.clientName.trim();
    final task = CrewTask.of(
      kind,
      draftId: property.draftId,
      property: property.property,
      tone: tone,
      clientName: clientName,
    );

    final outputs = <NanoSource, NanoPostOutput>{};
    void add(NanoSource source, NanoPostOutput o) {
      outputs[source] = o;
      _update(emit, _data.copyWith(posts: Map.of(outputs)));
    }

    if (_data.canUseNano) {
      final nano = await _nano.generate(
        NanoPrompts.propertyText(
          kind,
          property.property,
          tone,
          personaName: member.name,
          clientName: clientName,
        ),
      );
      add(
        NanoSource.nano,
        NanoPostOutput(text: nano.text, elapsed: nano.elapsed, note: nano.error),
      );
    }
    for (final (source, origin) in [
      (NanoSource.template, TextOrigin.template),
      (NanoSource.cloud, TextOrigin.ai),
    ]) {
      final watch = Stopwatch()..start();
      final result = await _runner.run(task, member, source: origin);
      add(
        source,
        result.fold(
          (text) => NanoPostOutput(
            text: text.text,
            elapsed: watch.elapsed,
            note: origin == TextOrigin.ai && text.origin != TextOrigin.ai
                ? 'il cloud non ha risposto: è il testo del modello'
                : null,
          ),
          (error) => NanoPostOutput(
            text: '',
            elapsed: watch.elapsed,
            note: error.message,
          ),
        ),
      );
    }
    logDiagnostic(
      '${kind.name} (${tone.name}): ${[for (final e in outputs.entries) '${e.key.name} ${e.value.elapsed.inMilliseconds} ms'].join(', ')}',
    );
    _update(emit, _data.copyWith(isWorking: false));
  }

  /// Post su un argomento: Nano (tre righe con le etichette), poi Gemini
  /// cloud (`write-topic-post`). Il modello non c'è.
  Future<void> _onTopicPost(
    NanoTopicPostRequested e,
    Emitter<UiState<NanoProbeData>> emit,
  ) async {
    if (_data.isWorking || !_data.canWriteTopicPost) return;
    final topic = _data.topic;
    final brief = _data.brief.trim();
    final tone = _data.tone;
    _update(
      emit,
      _data.copyWith(
        isWorking: true,
        topicPosts: const {},
        topicExpanded: const {},
      ),
    );

    final outputs = <NanoSource, NanoPostOutput>{};
    void add(NanoSource source, NanoPostOutput o) {
      outputs[source] = o;
      _update(emit, _data.copyWith(topicPosts: Map.of(outputs)));
    }

    if (_data.canUseNano) {
      final nano = await _nano.generate(
        NanoPrompts.topicPost(topic, brief, tone),
      );
      final parsed = nano.error == null
          ? NanoPrompts.parseTopicPost(nano.text)
          : null;
      add(
        NanoSource.nano,
        NanoPostOutput(
          text: parsed == null
              ? nano.text
              : NanoPrompts.formatTopicPost(
                  parsed.title,
                  parsed.text,
                  parsed.caption,
                ),
          elapsed: nano.elapsed,
          note: nano.error ??
              (parsed == null ? 'formato non rispettato: testo grezzo' : null),
        ),
      );
    }

    final watch = Stopwatch()..start();
    final result = await _topicPosts.write(
      topic: topic,
      brief: brief,
      tone: tone,
    );
    add(
      NanoSource.cloud,
      result.fold(
        (post) => NanoPostOutput(
          text: NanoPrompts.formatTopicPost(post.title, post.body, post.caption),
          elapsed: watch.elapsed,
        ),
        (error) => NanoPostOutput(
          text: '',
          elapsed: watch.elapsed,
          note: error.message,
        ),
      ),
    );
    logDiagnostic(
      'topicPost ${topic.name} (${tone.name}): ${[for (final e in outputs.entries) '${e.key.name} ${e.value.elapsed.inMilliseconds} ms'].join(', ')}',
    );
    _update(emit, _data.copyWith(isWorking: false));
  }

  Future<void> _onClassify(
    NanoClassifyRequested e,
    Emitter<UiState<NanoProbeData>> emit,
  ) async {
    if (_data.isWorking || !_data.canUseNano) return;
    final rows = List.of(_data.rows);
    _update(emit, _data.copyWith(isWorking: true));
    for (var i = 0; i < rows.length; i++) {
      final result = await _nano.generate(
        NanoPrompts.classify(rows[i].sentence),
        temperature: 0,
      );
      rows[i] = NanoClassRow(
        sentence: rows[i].sentence,
        local: rows[i].local,
        nano: result.error == null ? NanoPrompts.parseLabel(result.text) : null,
        elapsed: result.elapsed,
        error: result.error,
      );
      _update(emit, _data.copyWith(rows: List.of(rows)));
    }
    final agree = rows.where((r) => r.agrees).length;
    logDiagnostic('classify: d\'accordo $agree/${rows.length}');
    _update(emit, _data.copyWith(isWorking: false));
  }
}
