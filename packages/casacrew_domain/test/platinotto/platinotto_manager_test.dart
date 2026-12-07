import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart' hide Answer;

class MockInterpreter extends Mock implements PlatinottoInterpreter {}

class MockPlatinottoRepository extends Mock implements PlatinottoRepository {}

class MockRunner extends Mock implements CrewTaskRunner {}

class MockCrewRepository extends Mock implements CrewRepository {}

class MockDraftRepository extends Mock implements DraftRepository {}

const _trilocale = PropertySubject(
  title: 'Trilocale con terrazzo',
  city: 'Catania',
);
const _villa = PropertySubject(title: 'Villa al mare', city: 'Acireale');

const _mia = CrewMember(
  role: CrewRole.marketing,
  name: 'Mia',
  character: Character.brilliant,
);
const _leo = CrewMember(
  role: CrewRole.clients,
  name: 'Leo',
  character: Character.empathetic,
);
const _nico = CrewMember(
  role: CrewRole.visits,
  name: 'Nico',
  character: Character.precise,
);

const _text = GeneratedText(text: 'Testo pronto', origin: TextOrigin.template);

Draft _draft(String id, PropertySubject subject) =>
    Draft(id: id, caption: '', format: DraftFormat.square, subject: subject);

class PlatinottoManagerTest extends BaseTest {
  late MockInterpreter interpreter;
  late MockPlatinottoRepository repository;
  late MockRunner runner;
  late MockCrewRepository crew;
  late MockDraftRepository drafts;
  late PlatinottoManager manager;

  void stubDrafts(List<Draft> list) => when(
    () => drafts.watchAll(),
  ).thenAnswer((_) => Stream.value(Success(list)));

  void stubInterpret(String text, TaskInterpretation result) =>
      when(() => interpreter.interpret(text)).thenReturn(result);

  @override
  void setUpEach() {
    registerFallbackValue(
      const ListingTask(
        draftId: 'x',
        property: _trilocale,
        tone: Character.precise,
      ),
    );
    registerFallbackValue(_mia);

    interpreter = MockInterpreter();
    repository = MockPlatinottoRepository();
    runner = MockRunner();
    crew = MockCrewRepository();
    drafts = MockDraftRepository();

    when(
      () => crew.watchAll(),
    ).thenAnswer((_) => Stream.value(const Success([_mia, _leo, _nico])));
    stubDrafts([_draft('d1', _trilocale)]);
    when(
      () => runner.run(any(), any(), source: any(named: 'source')),
    ).thenAnswer((_) async => const Success(_text));

    manager = PlatinottoManager(
      interpreter,
      repository,
      runner,
      crew,
      drafts,
      newRequestId: () => 'req-1',
    );
  }

  @override
  void tests() {
    test(
      'interprete reale e manager: post chiaro senza fallback remoto',
      () async {
        final localManager = PlatinottoManager(
          const RuleBasedPlatinottoInterpreter(),
          repository,
          runner,
          crew,
          drafts,
        );
        await localManager.load();

        await localManager.send('Scrivimi un post Instagram per la casa');

        expect(
          localManager.current.step,
          const ReadyToGenerate(CrewTaskKind.socialPost),
        );
        verifyNever(
          () => repository.interpret(
            requestId: any(named: 'requestId'),
            text: any(named: 'text'),
          ),
        );
      },
    );

    group('send', () {
      test(
        'match locale con un solo immobile → pronto, nessuna chiamata al server',
        () async {
          await manager.load();
          stubInterpret(
            'Scrivi un post Instagram',
            const TaskMatch(CrewTaskKind.socialPost),
          );

          await manager.send('Scrivi un post Instagram');

          expect(
            manager.current.step,
            const ReadyToGenerate(CrewTaskKind.socialPost),
          );
          expect(manager.current.request.property?.draftId, 'd1');
          verifyNever(
            () => repository.interpret(
              requestId: any(named: 'requestId'),
              text: any(named: 'text'),
            ),
          );
        },
      );

      test(
        'più task plausibili → ChooseTask, nessuna chiamata al server',
        () async {
          await manager.load();
          const options = [
            CrewTaskKind.visitSheet,
            CrewTaskKind.pitch,
            CrewTaskKind.buyerQuestions,
          ];
          stubInterpret(
            'Prepara un contenuto per la visita',
            const TaskChoices(options),
          );

          await manager.send('Prepara un contenuto per la visita');

          expect(manager.current.step, const ChooseTask(options));
          expect(manager.current.request.candidates, options);
          verifyNever(
            () => repository.interpret(
              requestId: any(named: 'requestId'),
              text: any(named: 'text'),
            ),
          );
        },
      );

      test(
        'non capito → una sola chiamata al server con il requestId',
        () async {
          await manager.load();
          stubInterpret('Fammi qualcosa', const TaskUnresolved());
          when(
            () => repository.interpret(
              requestId: 'req-1',
              text: 'Fammi qualcosa',
            ),
          ).thenAnswer(
            (_) async => const Success(RemoteTask(CrewTaskKind.listing)),
          );

          await manager.send('Fammi qualcosa');

          expect(
            manager.current.step,
            const ReadyToGenerate(CrewTaskKind.listing),
          );
          verify(
            () => repository.interpret(
              requestId: 'req-1',
              text: 'Fammi qualcosa',
            ),
          ).called(1);
        },
      );

      test('il server chiede un chiarimento', () async {
        stubInterpret('boh', const TaskUnresolved());
        when(
          () => repository.interpret(
            requestId: any(named: 'requestId'),
            text: 'boh',
          ),
        ).thenAnswer(
          (_) async =>
              const Success(RemoteClarification('Per quale immobile?')),
        );

        await manager.send('boh');

        expect(
          manager.current.step,
          const AskClarification('Per quale immobile?'),
        );
      });

      test('il server risponde a una domanda generale', () async {
        stubInterpret('Come funziona il Team?', const TaskUnresolved());
        when(
          () => repository.interpret(
            requestId: any(named: 'requestId'),
            text: 'Come funziona il Team?',
          ),
        ).thenAnswer(
          (_) async => const Success(RemoteAnswer('Il Team prepara…')),
        );

        await manager.send('Come funziona il Team?');

        expect(manager.current.step, const Answer('Il Team prepara…'));
      });

      test('errore del server → error nello stato, non più busy', () async {
        stubInterpret('boh', const TaskUnresolved());
        when(
          () => repository.interpret(
            requestId: any(named: 'requestId'),
            text: 'boh',
          ),
        ).thenAnswer((_) async => const Failure(GenericError('offline')));

        await manager.send('boh');

        expect(manager.current.error, isA<GenericError>());
        expect(manager.current.isBusy, isFalse);
      });

      test('invio già in corso → il secondo viene ignorato', () async {
        stubInterpret('boh', const TaskUnresolved());
        when(
          () => repository.interpret(
            requestId: any(named: 'requestId'),
            text: 'boh',
          ),
        ).thenAnswer((_) async => const Success(RemoteAnswer('ok')));

        final first = manager.send('boh');
        await manager.send('boh');
        await first;

        verify(
          () => repository.interpret(
            requestId: any(named: 'requestId'),
            text: 'boh',
          ),
        ).called(1);
        expect(manager.current.messages.whereType<UserMessage>(), hasLength(1));
      });

      test('testo vuoto → nessun messaggio', () async {
        await manager.send('   ');

        expect(manager.current.messages, isEmpty);
        verifyNever(() => interpreter.interpret(any()));
      });

      test('il messaggio dell\'utente entra nella conversazione', () async {
        await manager.load();
        stubInterpret(
          'Scrivi un post',
          const TaskMatch(CrewTaskKind.socialPost),
        );

        await manager.send('  Scrivi un post ');

        expect(
          manager.current.messages.first,
          const UserMessage('Scrivi un post'),
        );
      });
    });

    group('dati mancanti', () {
      test(
        'due immobili → ChooseProperty, poi pronto con quello scelto',
        () async {
          stubDrafts([_draft('d1', _trilocale), _draft('d2', _villa)]);
          await manager.load();
          stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));

          await manager.send('post');
          expect(manager.current.step, isA<ChooseProperty>());

          manager.selectProperty(manager.current.properties[1]);

          expect(manager.current.request.property?.draftId, 'd2');
          expect(
            manager.current.step,
            const ReadyToGenerate(CrewTaskKind.socialPost),
          );
        },
      );

      test('nessun immobile → NoProperty', () async {
        stubDrafts([]);
        await manager.load();
        stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));

        await manager.send('post');

        expect(manager.current.step, const NoProperty());
      });

      test('task needsClient senza nome → AskClientName, poi pronto', () async {
        await manager.load();
        stubInterpret(
          'rispondi sul prezzo',
          const TaskMatch(CrewTaskKind.priceRequest),
        );

        await manager.send('rispondi sul prezzo');
        expect(manager.current.step, const AskClientName());

        manager.setClient(' Marco ');

        expect(manager.current.request.clientName, 'Marco');
        expect(
          manager.current.step,
          const ReadyToGenerate(CrewTaskKind.priceRequest),
        );
      });

      test(
        'dopo AskClientName il messaggio è il nome, senza interpretarlo',
        () async {
          await manager.load();
          stubInterpret(
            'rispondi sul prezzo',
            const TaskMatch(CrewTaskKind.priceRequest),
          );
          await manager.send('rispondi sul prezzo');

          await manager.send('Marco Rossi');

          expect(manager.current.request.clientName, 'Marco Rossi');
          expect(
            manager.current.step,
            const ReadyToGenerate(CrewTaskKind.priceRequest),
          );
          verifyNever(() => interpreter.interpret('Marco Rossi'));
        },
      );

      test('nome del cliente nella frase → pronto subito', () async {
        await manager.load();
        stubInterpret(
          'Rispondi a Marco che chiede il prezzo',
          const TaskMatch(
            CrewTaskKind.priceRequest,
            slots: TaskSlots(clientName: 'Marco'),
          ),
        );

        await manager.send('Rispondi a Marco che chiede il prezzo');

        expect(manager.current.request.clientName, 'Marco');
        expect(
          manager.current.step,
          const ReadyToGenerate(CrewTaskKind.priceRequest),
        );
      });

      test(
        'scelta tra le opzioni → conserva i dati, non chiama il server',
        () async {
          await manager.load();
          stubInterpret(
            'per la visita con Anna',
            const TaskChoices([
              CrewTaskKind.visitSheet,
              CrewTaskKind.buyerQuestions,
            ], slots: TaskSlots(clientName: 'Anna')),
          );
          await manager.send('per la visita con Anna');

          manager.selectTask(CrewTaskKind.visitSheet);

          expect(manager.current.request.kind, CrewTaskKind.visitSheet);
          expect(manager.current.request.candidates, isEmpty);
          expect(
            manager.current.step,
            const ReadyToGenerate(CrewTaskKind.visitSheet),
          );
          verifyNever(
            () => repository.interpret(
              requestId: any(named: 'requestId'),
              text: any(named: 'text'),
            ),
          );
        },
      );

      test('tono e fonte non avviano generazioni', () async {
        await manager.load();
        stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));
        await manager.send('post');

        manager.setTone(Character.precise);
        manager.setSource(TextOrigin.ai);

        expect(manager.current.request.tone, Character.precise);
        expect(manager.current.request.source, TextOrigin.ai);
        verifyNever(
          () => runner.run(any(), any(), source: any(named: 'source')),
        );
      });
    });

    group('generate', () {
      test(
        'richiesta completa → runner chiamato una volta con il comando giusto',
        () async {
          await manager.load();
          stubInterpret(
            'prezzo Marco',
            const TaskMatch(
              CrewTaskKind.priceRequest,
              slots: TaskSlots(clientName: 'Marco'),
            ),
          );
          await manager.send('prezzo Marco');
          manager.setSource(TextOrigin.ai);

          await manager.generate();

          verify(
            () => runner.run(
              const PriceRequestTask(
                draftId: 'd1',
                property: _trilocale,
                tone: Character.empathetic, // carattere di Leo (clienti)
                clientName: 'Marco',
              ),
              _leo,
              source: TextOrigin.ai,
            ),
          ).called(1);
          expect(
            manager.current.step,
            const Generated(CrewTaskKind.priceRequest, _text),
          );
        },
      );

      test(
        'dopo il testo tiene immobile e fonte, azzera task, cliente e tono',
        () async {
          await manager.load();
          stubInterpret(
            'prezzo Marco',
            const TaskMatch(
              CrewTaskKind.priceRequest,
              slots: TaskSlots(clientName: 'Marco'),
            ),
          );
          await manager.send('prezzo Marco');
          manager.setSource(TextOrigin.ai);

          await manager.generate();

          final request = manager.current.request;
          expect(request.kind, isNull);
          expect(request.clientName, isEmpty);
        expect(request.tone, isNull);
          expect(request.property?.draftId, 'd1');
          expect(request.source, TextOrigin.ai);
        },
      );

      test(
        'tono scelto dall\'utente → vince sul carattere del membro',
        () async {
          await manager.load();
          stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));
          await manager.send('post');
          manager.setTone(Character.precise);

          await manager.generate();

          verify(
            () => runner.run(
              const SocialPostTask(
                draftId: 'd1',
                property: _trilocale,
                tone: Character.precise,
              ),
              _mia,
              source: TextOrigin.template,
            ),
          ).called(1);
        },
      );

      test('regenerate torna al riepilogo con i dati di prima, senza generare', () async {
        await manager.load();
        stubInterpret(
          'prezzo Marco',
          const TaskMatch(
            CrewTaskKind.priceRequest,
            slots: TaskSlots(clientName: 'Marco'),
          ),
        );
        await manager.send('prezzo Marco');
        manager.setSource(TextOrigin.ai);
        await manager.generate();

        manager.regenerate();

        expect(
          manager.current.step,
          const ReadyToGenerate(CrewTaskKind.priceRequest),
        );
        final request = manager.current.request;
        expect(request.clientName, 'Marco');
        expect(request.tone, Character.empathetic);
        expect(request.source, TextOrigin.ai);
        expect(request.property?.draftId, 'd1');
        verify(() => runner.run(any(), any(), source: any(named: 'source')))
            .called(1);
      });

      test('dopo regenerate si cambia tono e si prepara il testo nuovo', () async {
        await manager.load();
        stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));
        await manager.send('post');
        await manager.generate();
        manager.regenerate();

        manager.setTone(Character.precise);
        await manager.generate();

        verify(
          () => runner.run(
            const SocialPostTask(
              draftId: 'd1',
              property: _trilocale,
              tone: Character.precise,
            ),
            _mia,
            source: TextOrigin.template,
          ),
        ).called(1);
      });

      test('regenerate senza un testo precedente non fa niente', () async {
        await manager.load();

        manager.regenerate();

        expect(manager.current.step, isNull);
        verifyNever(() => runner.run(any(), any(), source: any(named: 'source')));
      });

      test('senza task scelto → non chiama il runner', () async {
        await manager.load();

        await manager.generate();

        verifyNever(
          () => runner.run(any(), any(), source: any(named: 'source')),
        );
      });

      test('errore del runner → error nello stato, task conservato', () async {
        await manager.load();
        stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));
        when(
          () => runner.run(any(), any(), source: any(named: 'source')),
        ).thenAnswer((_) async => const Failure(GenericError()));
        await manager.send('post');

        await manager.generate();

        expect(manager.current.error, isA<GenericError>());
        expect(manager.current.isBusy, isFalse);
        expect(manager.current.request.kind, CrewTaskKind.socialPost);
      });
    });

    group('grafica', () {
      test('un immobile → GraphicReady e graphicDraft restituisce la bozza', () async {
        await manager.load();
        stubInterpret('grafica', const GraphicMatch());

        await manager.send('grafica');

        expect(manager.current.step, isA<GraphicReady>());
        expect(manager.graphicDraft()?.id, 'd1');
        verifyNever(() => runner.run(any(), any(), source: any(named: 'source')));
      });

      test('due immobili → ChooseProperty, poi GraphicReady con quello scelto', () async {
        stubDrafts([_draft('d1', _trilocale), _draft('d2', _villa)]);
        await manager.load();
        stubInterpret('grafica', const GraphicMatch());
        await manager.send('grafica');
        expect(manager.current.step, isA<ChooseProperty>());

        manager.selectProperty(manager.current.properties[1]);

        expect(manager.graphicDraft()?.id, 'd2');
      });

      test('senza GraphicReady graphicDraft è null', () async {
        await manager.load();

        expect(manager.graphicDraft(), isNull);
      });
    });

    group('post su un argomento', () {
      const post = TopicPost(
        topic: DraftTopic.consigliVendita,
        title: 'Tre consigli per vendere',
        body: 'Prezzo giusto, foto curate, documenti pronti.',
        caption: 'Vendere casa senza stress',
      );

      void stubTopicPost(String text) => when(
        () => repository.interpret(
          requestId: any(named: 'requestId'),
          text: text,
          topicPost: true,
        ),
      ).thenAnswer((_) async => const Success(RemoteTopicPost(post)));

      test('TopicPostMatch → server con topicPost e TopicPostReady', () async {
        await manager.load();
        stubInterpret('post consigli', const TopicPostMatch());
        stubTopicPost('post consigli');

        await manager.send('post consigli');

        expect(manager.current.step, const TopicPostReady(post));
        final draft = manager.topicPostDraft();
        expect(draft?.id, isEmpty);
        expect(draft?.caption, post.caption);
        expect(
          draft?.subject,
          const TopicSubject(
            topic: DraftTopic.consigliVendita,
            title: 'Tre consigli per vendere',
            body: 'Prezzo giusto, foto curate, documenti pronti.',
          ),
        );
      });

      test('regenerate chiede cosa cambiare, poi manda la modifica al server', () async {
        await manager.load();
        stubInterpret('post consigli', const TopicPostMatch());
        stubTopicPost('post consigli');
        when(
          () => repository.interpret(
            requestId: any(named: 'requestId'),
            text: 'più breve',
            topicPost: true,
            revise: post,
          ),
        ).thenAnswer((_) async => const Success(RemoteTopicPost(post)));
        await manager.send('post consigli');

        manager.regenerate();
        expect(manager.current.step, const AskTopicChange());

        await manager.send('più breve');

        verify(
          () => repository.interpret(
            requestId: any(named: 'requestId'),
            text: 'più breve',
            topicPost: true,
            revise: post,
          ),
        ).called(1);
        verifyNever(() => interpreter.interpret('più breve'));
        expect(manager.current.step, const TopicPostReady(post));
      });

      test('titolo e testo troppo lunghi vengono tagliati ai limiti', () {
        final long = TopicPost(
          topic: DraftTopic.curiosita,
          title: 'x' * 200,
          body: 'y' * 500,
          caption: 'c',
        ).toDraft().subject as TopicSubject;

        expect(long.title.length, DraftLimits.topicTitle);
        expect(long.body?.length, DraftLimits.topicBody);
      });
    });

    group('useAsCaption', () {
      Future<void> generatePost() async {
        await manager.load();
        stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));
        await manager.send('post');
        await manager.generate();
      }

      test('salva il post generato come didascalia della bozza', () async {
        registerFallbackValue(_draft('x', _trilocale));
        when(() => drafts.update(any())).thenAnswer((_) async => const Success(null));
        await generatePost();

        await manager.useAsCaption();

        final saved = verify(() => drafts.update(captureAny())).captured.single as Draft;
        expect(saved.id, 'd1');
        expect(saved.caption, 'Testo pronto');
        expect(manager.current.step, isA<CaptionSaved>());
        expect(manager.current.properties.single.draft.caption, 'Testo pronto');
      });

      test('non vale per gli altri testi del Team', () async {
        registerFallbackValue(_draft('x', _trilocale));
        await manager.load();
        stubInterpret('pitch', const TaskMatch(CrewTaskKind.pitch));
        await manager.send('pitch');
        await manager.generate();

        await manager.useAsCaption();

        verifyNever(() => drafts.update(any()));
      });

      test('errore nel salvataggio → error nello stato', () async {
        registerFallbackValue(_draft('x', _trilocale));
        when(() => drafts.update(any()))
            .thenAnswer((_) async => const Failure(GenericError()));
        await generatePost();

        await manager.useAsCaption();

        expect(manager.current.error, isA<GenericError>());
        expect(manager.current.isBusy, isFalse);
      });
    });

    group('stato', () {
      test('state emette subito lo stato attuale, poi i cambiamenti', () async {
        await manager.load();
        stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));
        final states = <PlatinottoState>[];
        final sub = manager.state.listen(states.add);
        await pump();

        await manager.send('post');
        await pump();
        await sub.cancel();

        expect(states.first.properties, hasLength(1));
        expect(
          states.last.step,
          const ReadyToGenerate(CrewTaskKind.socialPost),
        );
      });

      test('restart → messaggi vuoti, tiene immobili e fonte', () async {
        await manager.load();
        stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));
        await manager.send('post');
        manager.setSource(TextOrigin.ai);
        await manager.generate();

        manager.restart();

        expect(manager.current.messages, isEmpty);
        expect(manager.current.request.kind, isNull);
        expect(manager.current.request.source, TextOrigin.ai);
        expect(manager.current.properties, hasLength(1));
        manager.regenerate();
        verify(() => runner.run(any(), any(), source: any(named: 'source')))
            .called(1);
      });

      test('reset → conversazione vuota', () async {
        await manager.load();
        stubInterpret('post', const TaskMatch(CrewTaskKind.socialPost));
        await manager.send('post');

        manager.reset();

        expect(manager.current, const PlatinottoState());
      });
    });
  }
}

void main() => PlatinottoManagerTest().run();
