import 'dart:async';

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_assistant/src/presentation/platinotto_chat/event/platinotto_chat_event.dart';
import 'package:casacrew_assistant/src/presentation/platinotto_chat/viewmodel/platinotto_chat_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart' hide Answer;
import 'package:casacrew_assistant/src/domain/domain.dart';

class MockPlatinottoManager extends Mock implements PlatinottoManager {}

const _subject = PropertySubject(title: 'Trilocale', city: 'Catania');

const _home = PlatinottoProperty(
  draft: Draft(
    id: 'd1',
    caption: '',
    format: DraftFormat.square,
    subject: _subject,
  ),
  property: _subject,
);

const _homeWithCaption = PlatinottoProperty(
  draft: Draft(
    id: 'd1',
    caption: 'Didascalia esistente',
    format: DraftFormat.square,
    subject: _subject,
  ),
  property: _subject,
);

class PlatinottoChatViewModelTest
    extends ViewModelTest<PlatinottoChatViewModel> {
  late MockPlatinottoManager manager;
  late StreamController<PlatinottoState> conversation;

  @override
  void setUpEach() {
    registerFallbackValue(_home);
    manager = MockPlatinottoManager();
    conversation = StreamController<PlatinottoState>.broadcast();
    when(() => manager.current).thenReturn(const PlatinottoState());
    when(() => manager.state).thenAnswer((_) => conversation.stream);
    when(() => manager.load()).thenAnswer((_) async {});
    when(() => manager.send(any())).thenAnswer((_) async {});
    when(() => manager.generate()).thenAnswer((_) async {});
    when(() => manager.useAsCaption()).thenAnswer((_) async {});
  }

  @override
  PlatinottoChatViewModel createViewModel() => PlatinottoChatViewModel(manager);

  @override
  void tests() {
    test('InitPlatinottoChat mostra la conversazione già presente', () async {
      const existing = PlatinottoState(messages: [UserMessage('ciao')]);
      when(() => manager.current).thenReturn(existing);

      await pump();

      expect(vm.state.data?.conversation, existing);
      verify(() => manager.load()).called(1);
    });

    test('InitPlatinottoChat osserva i nuovi stati del manager', () async {
      await pump();
      const updated = PlatinottoState(messages: [UserMessage('un post')]);

      conversation.add(updated);
      await pump();

      expect(vm.state.data?.conversation, updated);
    });

    test('PlatinottoSendRequested inoltra il testo al manager', () async {
      await vm.dispatchAndWait(const PlatinottoSendRequested('un post'));

      verify(() => manager.send('un post')).called(1);
    });

    test('PlatinottoShortcutSelected fa partire il flusso nel manager', () async {
      await vm.dispatchAndWait(
        const PlatinottoShortcutSelected(GraphicShortcut(), 'Grafica immobile'),
      );

      verify(
        () => manager.quickStart(const GraphicShortcut(), 'Grafica immobile'),
      ).called(1);
    });

    test('PlatinottoTaskSelected sceglie il task nel manager', () async {
      await vm.dispatchAndWait(
        const PlatinottoTaskSelected(CrewTaskKind.pitch),
      );

      verify(() => manager.selectTask(CrewTaskKind.pitch)).called(1);
    });

    test('PlatinottoTopicSelected chiama selectTopic', () async {
      await vm.dispatchAndWait(
        const PlatinottoTopicSelected(DraftTopic.consigliAcquisto),
      );

      verify(() => manager.selectTopic(DraftTopic.consigliAcquisto)).called(1);
    });

    test('PlatinottoWriteTopicPostRequested chiama writeTopicPost', () async {
      when(() => manager.writeTopicPost()).thenAnswer((_) async {});

      await vm.dispatchAndWait(const PlatinottoWriteTopicPostRequested());

      verify(() => manager.writeTopicPost()).called(1);
    });

    test('PlatinottoPropertySelected sceglie l\'immobile nel manager', () async {
      await vm.dispatchAndWait(const PlatinottoPropertySelected(_home));

      verify(() => manager.selectProperty(_home)).called(1);
    });

    test('PlatinottoToneChanged cambia il tono nel manager', () async {
      await vm.dispatchAndWait(const PlatinottoToneChanged(Character.precise));

      verify(() => manager.setTone(Character.precise)).called(1);
    });

    test('PlatinottoSourceChanged cambia la fonte nel manager', () async {
      await vm.dispatchAndWait(const PlatinottoSourceChanged(TextOrigin.ai));

      verify(() => manager.setSource(TextOrigin.ai)).called(1);
    });

    test('PlatinottoGenerateRequested genera una volta', () async {
      await vm.dispatchAndWait(const PlatinottoGenerateRequested());

      verify(() => manager.generate()).called(1);
    });

    test('PlatinottoRegenerateRequested rigenera nel manager', () async {
      await vm.dispatchAndWait(const PlatinottoRegenerateRequested());

      verify(() => manager.regenerate()).called(1);
    });

    test('PlatinottoRestartRequested ricomincia nel manager', () async {
      await vm.dispatchAndWait(const PlatinottoRestartRequested());

      verify(() => manager.restart()).called(1);
    });

    test('PlatinottoCopyRequested copia l\'ultimo testo preparato', () async {
      await pump();
      const text = GeneratedText(text: 'Testo pronto', origin: TextOrigin.ai);
      conversation.add(
        const PlatinottoState(
          messages: [
            PlatinottoMessage(Generated(CrewTaskKind.socialPost, text)),
          ],
        ),
      );
      await pump();
      final future = expectLater(
        vm.uiEvents,
        emits(
          isA<PlatinottoCopyEffect>().having((e) => e.text, 'text', 'Testo pronto'),
        ),
      );

      vm.dispatch(const PlatinottoCopyRequested());
      await future;
    });

    test('PlatinottoOpenTopicPostRequested apre la bozza del post', () async {
      const post = TopicPost(
        topic: DraftTopic.curiosita,
        title: 'Titolo',
        body: 'Testo',
        caption: 'Didascalia',
      );
      when(() => manager.topicPostDraft()).thenReturn(post.toDraft());
      await pump();
      final future = expectLater(
        vm.uiEvents,
        emits(
          isA<PlatinottoOpenDraftEffect>()
              .having((e) => e.draft.kind, 'kind', DraftKind.topic),
        ),
      );

      vm.dispatch(const PlatinottoOpenTopicPostRequested());
      await future;
    });

    test('PlatinottoUseAsCaptionRequested senza didascalia salva subito', () async {
      when(() => manager.current).thenReturn(
        const PlatinottoState(request: PlatinottoRequest(property: _home)),
      );

      await vm.dispatchAndWait(const PlatinottoUseAsCaptionRequested());

      verify(() => manager.useAsCaption()).called(1);
    });

    test('PlatinottoUseAsCaptionRequested con didascalia chiede conferma', () async {
      when(() => manager.current).thenReturn(
        const PlatinottoState(
          request: PlatinottoRequest(property: _homeWithCaption),
        ),
      );
      await pump();
      final future = expectLater(
        vm.uiEvents,
        emits(isA<PlatinottoConfirmReplaceCaptionEffect>()),
      );

      vm.dispatch(const PlatinottoUseAsCaptionRequested());
      await future;
      verifyNever(() => manager.useAsCaption());
    });

    test('PlatinottoUseAsCaptionConfirmed salva la didascalia', () async {
      await vm.dispatchAndWait(const PlatinottoUseAsCaptionConfirmed());

      verify(() => manager.useAsCaption()).called(1);
    });

    test('didascalia salvata → apre lo Studio sulla bozza', () async {
      when(() => manager.current).thenReturn(
        const PlatinottoState(messages: [PlatinottoMessage(CaptionSaved(_home))]),
      );
      await pump();
      final future = expectLater(
        vm.uiEvents,
        emits(
          isA<PlatinottoOpenDraftEffect>().having((e) => e.draft.id, 'id', 'd1'),
        ),
      );

      vm.dispatch(const PlatinottoUseAsCaptionConfirmed());
      await future;
    });

    test('PlatinottoCopyRequested copia la didascalia del post', () async {
      await pump();
      conversation.add(
        const PlatinottoState(
          messages: [
            PlatinottoMessage(
              TopicPostReady(
                TopicPost(
                  topic: DraftTopic.curiosita,
                  title: 'Titolo',
                  body: 'Testo',
                  caption: 'Didascalia del post',
                ),
              ),
            ),
          ],
        ),
      );
      await pump();
      final future = expectLater(
        vm.uiEvents,
        emits(
          isA<PlatinottoCopyEffect>()
              .having((e) => e.text, 'text', 'Didascalia del post'),
        ),
      );

      vm.dispatch(const PlatinottoCopyRequested());
      await future;
    });

    test('PlatinottoCopyRequested senza testo non emette niente', () async {
      await pump();
      final events = <Object?>[];
      final sub = vm.uiEvents.listen(events.add);

      await vm.dispatchAndWait(const PlatinottoCopyRequested());
      await pump();
      await sub.cancel();

      expect(events, isEmpty);
    });
  }
}

void main() => PlatinottoChatViewModelTest().run();
