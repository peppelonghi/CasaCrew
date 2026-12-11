import 'dart:async';

import 'package:casacrew_core/casacrew_core.dart' show casacrewPrint;

import 'package:casacrew_domain/casacrew_domain.dart';
import '../domain.dart';

/// Il regista di Platinotto: capisce cosa vuole l'utente, raccoglie i dati che
/// mancano e fa scrivere il testo al Team ([CrewTaskRunner]).
///
/// Possiede lo stato della conversazione ([state]); il ViewModel lo osserva e
/// lo chiama, senza tenerne una copia. Voce e tastiera arrivano qui allo
/// stesso modo, come testo ([send]).
///
/// Un'istanza per utente loggato: la conversazione sopravvive all'uscita dalla
/// chat e si svuota con [reset]. Se riceve [resetOn] (es. il logout), si
/// azzera da sola a ogni evento: chi fa logout non deve conoscere Platinotto.
class PlatinottoManager {
  PlatinottoManager(
    this._interpreter,
    this._runner,
    this._crewRepository,
    this._draftRepository, {
    required TopicPostRepository topicPosts,
    Stream<void>? resetOn,
    SaveCaption? saveCaption,
  }) : _topicPosts = topicPosts,
       _saveCaption = saveCaption ?? SaveCaption(_draftRepository) {
    _resetSubscription = resetOn?.listen((_) => reset());
  }

  final PlatinottoInterpreter _interpreter;
  final CrewTaskRunner _runner;
  final CrewRepository _crewRepository;
  final DraftRepository _draftRepository;
  final SaveCaption _saveCaption;
  final TopicPostRepository _topicPosts;
  StreamSubscription<void>? _resetSubscription;

  final _controller = StreamController<PlatinottoState>.broadcast();
  PlatinottoState _current = const PlatinottoState();
  List<CrewMember> _crew = const [];

  /// L'ultimo testo del Team eseguito e il suo risultato: servono a
  /// [regenerate] e a [useAsCaption].
  PlatinottoRequest? _lastGenerated;
  GeneratedText? _lastText;

  /// L'ultimo post su un argomento: [regenerate] lo manda al server insieme
  /// a cosa cambiare.
  TopicPost? _lastTopicPost;

  /// L'ultimo risultato è un post su un argomento (non un testo del Team).
  bool _lastWasTopic = false;

  /// Di cosa parla l'ultimo post su un argomento: serve a Rigenera.
  String _topicBrief = '';

  /// Lo stato attuale, poi ogni cambiamento.
  Stream<PlatinottoState> get state async* {
    yield _current;
    yield* _controller.stream;
  }

  PlatinottoState get current => _current;

  /// Carica squadra e immobili delle bozze. Da chiamare all'apertura della
  /// chat: rilegge ogni volta, così vede le bozze create nel frattempo.
  Future<void> load() async {
    final crew = await _crewRepository.watchAll().first;
    _crew = crew.dataOrNull ?? const [];
    _log('load: squadra=${_crew.map((m) => m.role.name).toList()}');

    final drafts = await _draftRepository.watchAll().first;
    drafts.fold(
      (list) => _emit(_current.copyWith(properties: [
        for (final d in list) ?PlatinottoProperty.fromDraft(d),
      ])),
      (error) {
        _log('load: bozze non caricate', error: error);
        _emit(_current.copyWith(error: () => error));
      },
    );
    _log('load: immobili=${_current.properties.length}');
  }

  /// Un messaggio dell'utente, scritto o dettato (solo il testo finale).
  Future<void> send(String text) async {
    final message = text.trim();
    if (message.isEmpty) return;
    if (_current.isBusy) {
      _log('send ignorato: operazione in corso');
      return;
    }
    _log('send: "$message"');

    final waitingForClient = _current.step is AskClientName;
    final changingTopicPost = _current.step is AskTopicChange;
    final askedTopic = _current.step;
    _emit(_current.copyWith(
      messages: [..._current.messages, UserMessage(message)],
      error: () => null,
    ));

    // Platinotto ha appena chiesto il nome: la risposta è il nome.
    if (waitingForClient) {
      _log('send: risposta al nome del cliente');
      setClient(message);
      return;
    }

    // Platinotto ha chiesto di cosa parlare: la risposta è il brief. Prima di
    // scrivere si sceglie il tono (riepilogo), come per i testi del Team.
    if (askedTopic is AskTopic) {
      _log('send: brief del post (${askedTopic.topic.name})');
      if (_current.request.tone == null) {
        final tone = _memberFor(CrewTaskKind.socialPost)?.character;
        if (tone != null) {
          _emit(_current.copyWith(
            request: _current.request.copyWith(tone: () => tone),
          ));
        }
      }
      _say(TopicReady(askedTopic.topic, message));
      return;
    }

    // Platinotto ha chiesto cosa cambiare nel post: si rifà quello.
    final previous = _lastTopicPost;
    if (changingTopicPost && previous != null) {
      _log('send: modifica del post "${previous.title}"');
      await _writeTopicPost(
        _topicBrief,
        topic: previous.topic,
        previous: previous,
        change: message,
      );
      return;
    }

    final interpretation = _interpreter.interpret(message);
    _log('interprete locale: $interpretation');
    switch (interpretation) {
      case TaskMatch(:final kind, :final slots):
        _chooseKind(kind, slots);
      case TaskChoices(:final kinds, :final slots):
        _emit(_current.copyWith(
          request: _withSlots(_current.request, slots)
              .copyWith(kind: () => null, candidates: kinds),
        ));
        _say(ChooseTask(kinds));
      case HelpMatch(:final topic):
        _log('help: ${topic.name}');
        _say(HelpAnswer(topic));
      // «Grafica immobile»: la didascalia del post, poi lo Studio.
      case GraphicMatch():
        _chooseKind(CrewTaskKind.socialPost, TaskSlots.empty);
      case TopicPostMatch():
        _say(const ChooseTopic());
      case TaskUnresolved():
        // Niente server: Platinotto lo dice e rimette le chip.
        _log('non capito');
        _say(const HelpAnswer(HelpTopic.notUnderstood));
    }
  }

  /// La bozza nuova del post su un argomento da aprire nel tab Post, quando
  /// Platinotto l'ha appena preparato ([TopicPostReady]).
  Draft? topicPostDraft() {
    final step = _current.step;
    if (step is! TopicPostReady) return null;
    _log('openTopicPost: ${step.post}');
    return step.post.toDraft();
  }

  /// «Usa come didascalia»: salva l'ultimo post social generato nella bozza
  /// del suo immobile, sostituendo la didascalia attuale.
  Future<void> useAsCaption() async {
    final request = _lastGenerated;
    final property = request?.property;
    final text = _lastText?.text.trim() ?? '';
    if (_current.isBusy ||
        _lastWasTopic ||
        request?.kind != CrewTaskKind.socialPost ||
        property == null ||
        text.isEmpty) {
      _log('useAsCaption ignorato: task=${request?.kind?.name}');
      return;
    }
    _log('useAsCaption: ${property.draftId}');
    _emit(_current.copyWith(isBusy: true, error: () => null));
    final result = await _saveCaption(property.draft, text);
    switch (result) {
      case Success(data: final updated):
        final saved = PlatinottoProperty(
          draft: updated,
          property: property.property,
        );
        _log('useAsCaption: ok');
        _emit(_current.copyWith(
          isBusy: false,
          properties: [
            for (final p in _current.properties)
              p.draftId == saved.draftId ? saved : p,
          ],
          request: _current.request.property?.draftId == saved.draftId
              ? _current.request.copyWith(property: () => saved)
              : null,
        ));
        _lastGenerated = request!.copyWith(property: () => saved);
        _say(CaptionSaved(saved));
      case Failure(:final error):
        _log('useAsCaption: errore', error: error);
        _emit(_current.copyWith(isBusy: false, error: () => error));
    }
  }

  /// Una chip veloce: [label] compare come messaggio dell'utente e parte lo
  /// stesso flusso di quando lo scrive, senza passare dall'interprete.
  void quickStart(PlatinottoShortcut shortcut, String label) {
    if (_current.isBusy) {
      _log('quickStart ignorato: operazione in corso');
      return;
    }
    _log('quickStart: $shortcut');
    _emit(_current.copyWith(
      messages: [..._current.messages, UserMessage(label)],
      error: () => null,
    ));
    switch (shortcut) {
      case TaskShortcut(:final kind):
        _chooseKind(kind, TaskSlots.empty);
      case GraphicShortcut():
        _chooseKind(CrewTaskKind.socialPost, TaskSlots.empty);
      case TopicPostShortcut():
        _say(const ChooseTopic());
    }
  }

  /// Post su un argomento: l'utente sceglie l'argomento tra le 3 chip.
  /// Platinotto chiede poi di cosa parlare.
  void selectTopic(DraftTopic topic) {
    if (_current.isBusy) return;
    _log('selectTopic: ${topic.name}');
    _say(AskTopic(topic));
  }

  /// «Prepara il post» dal riepilogo del post su un argomento ([TopicReady]),
  /// con il tono scelto.
  Future<void> writeTopicPost() async {
    final step = _current.step;
    if (_current.isBusy || step is! TopicReady) {
      _log('writeTopicPost ignorato: step=$step');
      return;
    }
    await _writeTopicPost(step.brief, topic: step.topic);
  }

  /// L'utente sceglie un task tra le opzioni mostrate.
  void selectTask(CrewTaskKind kind) {
    if (_current.isBusy) return;
    _log('selectTask: ${kind.name}');
    _chooseKind(kind, TaskSlots.empty);
  }

  /// L'utente sceglie l'immobile.
  void selectProperty(PlatinottoProperty property) {
    if (_current.isBusy) return;
    _log('selectProperty: ${property.draftId}');
    _emit(_current.copyWith(
      request: _current.request.copyWith(property: () => property),
    ));
    _advance();
  }

  /// L'utente scrive il nome del cliente.
  void setClient(String name) {
    if (_current.isBusy) return;
    _log('setClient: "${name.trim()}"');
    _emit(_current.copyWith(
      request: _current.request.copyWith(clientName: name.trim()),
    ));
    _advance();
  }

  /// Cambia il tono. Non genera niente.
  void setTone(Character tone) {
    _log('setTone: ${tone.name}');
    _emit(_current.copyWith(
      request: _current.request.copyWith(tone: () => tone),
    ));
  }

  /// Cambia chi scrive il testo: modello o AI. Non genera niente.
  void setSource(TextOrigin source) {
    _log('setSource: ${source.name}');
    _emit(_current.copyWith(
      request: _current.request.copyWith(source: source),
    ));
  }

  /// «Prepara il testo»: crea il [CrewTask] e lo fa eseguire una volta.
  Future<void> generate() async {
    final request = _current.request;
    final kind = request.kind;
    final property = request.property;
    if (_current.isBusy || kind == null || property == null) {
      _log('generate ignorato: busy=${_current.isBusy} '
          'task=${kind?.name} immobile=${property?.draftId}');
      return;
    }
    if (kind.needsClient && request.clientName.isEmpty) {
      _log('generate: manca il nome del cliente');
      _say(const AskClientName());
      return;
    }

    final member = _memberFor(kind);
    if (member == null) {
      _log('generate: nessun membro per il ruolo ${kind.role.name}');
      _emit(_current.copyWith(
        error: () => const GenericError('No crew member for this task'),
      ));
      return;
    }

    _log('generate: ${kind.name} immobile=${property.draftId} '
        'tono=${(request.tone ?? member.character).name} '
        'fonte=${request.source.name}');
    _emit(_current.copyWith(isBusy: true, error: () => null));
    final task = CrewTask.of(
      kind,
      draftId: property.draftId,
      property: property.property,
      tone: request.tone ?? member.character,
      clientName: request.clientName,
    );
    final result = await _runner.run(task, member, source: request.source);
    result.fold(
      (text) {
        _lastGenerated = request.copyWith(tone: () => task.tone);
        _lastText = text;
        _lastWasTopic = false;
        _log('generate: ok, origine=${text.origin.name} '
            'caratteri=${text.text.length}');
        // Tiene immobile e fonte per la prossima richiesta. Il tono si
        // azzera: il prossimo task riparte dal carattere del suo membro.
        _emit(_current.copyWith(
          isBusy: false,
          request: _current.request.copyWith(
            kind: () => null,
            candidates: const [],
            clientName: '',
            tone: () => null,
          ),
        ));
        _say(Generated(kind, text));
      },
      (error) {
        _log('generate: errore', error: error);
        _emit(_current.copyWith(isBusy: false, error: () => error));
      },
    );
  }

  /// «Rigenera»: riesegue l'ultimo testo con gli stessi dati (task,
  /// immobile, cliente, tono e fonte). Con l'AI è una nuova chiamata.
  ///
  /// Non rigenera subito: chiede come rifarlo.
  /// - Testo del Team: rimostra il riepilogo con i dati di prima (tono e
  ///   fonte da cambiare), poi si preme «Prepara il testo».
  /// - Post su un argomento: chiede «Cosa vuoi cambiare?»; la risposta va al
  ///   server insieme al post di prima.
  void regenerate() {
    if (_current.isBusy) {
      _log('regenerate ignorato: operazione in corso');
      return;
    }
    if (_lastWasTopic && _lastTopicPost != null) {
      _log('regenerate: chiedo cosa cambiare nel post');
      return _say(const AskTopicChange());
    }
    final last = _lastGenerated;
    final kind = last?.kind;
    if (last == null || kind == null) {
      _log('regenerate ignorato: nessun testo precedente');
      return;
    }
    _log('regenerate: riepilogo di ${kind.name}');
    _emit(_current.copyWith(request: last));
    _say(ReadyToGenerate(kind));
  }

  /// «Ricomincia»: nuova conversazione. Tiene squadra, immobili e fonte
  /// scelta, svuota messaggi e dati raccolti.
  void restart() {
    if (_current.isBusy) return;
    _log('restart');
    _clearLast();
    _emit(PlatinottoState(
      properties: _current.properties,
      request: PlatinottoRequest(source: _current.request.source),
    ));
  }

  /// Svuota la conversazione (logout).
  void reset() {
    _log('reset');
    _crew = const [];
    _clearLast();
    _emit(const PlatinottoState());
  }

  /// Chiude lo stream. Solo quando l'istanza non serve più.
  Future<void> dispose() async {
    await _resetSubscription?.cancel();
    await _controller.close();
  }

  // ---------------------------------------------------------------------------

  /// Post su un argomento (o la sua modifica). Il tono è quello scelto nella
  /// chat, altrimenti quello del Marketing.
  Future<void> _writeTopicPost(
    String brief, {
    required DraftTopic topic,
    TopicPost? previous,
    String? change,
  }) async {
    final tone = _current.request.tone ??
        _memberFor(CrewTaskKind.socialPost)?.character ??
        Character.empathetic;
    _log('topicPost: ${topic.name} tono=${tone.name} '
        'modifica=${change != null}');
    _emit(_current.copyWith(isBusy: true));
    final result = await _topicPosts.write(
      topic: topic,
      brief: brief,
      tone: tone,
      previous: previous,
      change: change,
    );
    _emit(_current.copyWith(isBusy: false));
    switch (result) {
      case Success(data: final post):
        _log('topicPost: ok $post');
        _lastTopicPost = post;
        _lastWasTopic = true;
        _topicBrief = brief;
        _say(TopicPostReady(post));
      case Failure(:final error):
        _log('topicPost: errore', error: error);
        _emit(_current.copyWith(error: () => error));
    }
  }

  void _chooseKind(CrewTaskKind kind, TaskSlots slots) {
    final request = _current.request.copyWith(
      kind: () => kind,
      candidates: const [],
      // Il nome del cliente vale solo per il task in cui è stato dato.
      clientName: slots.clientName?.trim() ?? '',
    );
    _emit(_current.copyWith(request: request));
    _advance();
  }

  /// Decide il prossimo passo in base ai dati che mancano.
  void _advance() {
    final request = _current.request;
    final kind = request.kind;
    if (kind == null) return;

    if (request.property == null) {
      final properties = _current.properties;
      if (properties.isEmpty) return _say(const NoProperty());
      if (properties.length > 1) {
        return _say(ChooseProperty(properties));
      }
      _log('immobile scelto in automatico: ${properties.single.draftId}');
      _emit(_current.copyWith(
        request: request.copyWith(property: () => properties.single),
      ));
    }

    if (kind.needsClient && _current.request.clientName.isEmpty) {
      return _say(const AskClientName());
    }
    // Tono di partenza: il carattere del membro del ruolo, come nel tab Team.
    if (_current.request.tone == null) {
      final tone = _memberFor(kind)?.character;
      if (tone != null) {
        _emit(_current.copyWith(
          request: _current.request.copyWith(tone: () => tone),
        ));
      }
    }
    _say(ReadyToGenerate(kind));
  }

  PlatinottoRequest _withSlots(PlatinottoRequest request, TaskSlots slots) {
    final name = slots.clientName?.trim();
    return name == null || name.isEmpty
        ? request
        : request.copyWith(clientName: name);
  }

  void _clearLast() {
    _lastGenerated = null;
    _lastText = null;
    _lastTopicPost = null;
    _lastWasTopic = false;
    _topicBrief = '';
  }

  /// Massimo della didascalia di una bozza.

  CrewMember? _memberFor(CrewTaskKind kind) =>
      _crew.where((m) => m.role == kind.role).firstOrNull;

  void _say(PlatinottoStep step) {
    // Del testo generato si logga solo il tipo: può contenere dati dei clienti.
    _log('step: ${step is Generated ? 'Generated(${step.kind.name})' : step}');
    _emit(_current.copyWith(
      messages: [..._current.messages, PlatinottoMessage(step)],
    ));
  }

  /// Traccia di debug (`Casacrew --> [Platinotto] …`). Mai dati dei clienti
  /// oltre a quelli già scritti dall'utente nella chat.
  void _log(String message, {CasacrewError<dynamic>? error}) =>
      casacrewPrint('[Platinotto] $message'
          '${error == null ? '' : ' | ${error.code}: ${error.message}'}');

  void _emit(PlatinottoState next) {
    _current = next;
    if (!_controller.isClosed) _controller.add(next);
  }
}
