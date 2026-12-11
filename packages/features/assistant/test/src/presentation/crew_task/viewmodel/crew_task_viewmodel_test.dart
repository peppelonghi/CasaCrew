import 'package:casacrew_core/casacrew_core.dart' show MessageEvent;
import 'package:casacrew_assistant/casacrew_assistant.dart';
import 'package:casacrew_assistant/src/presentation/crew_task/event/crew_task_event.dart';
import 'package:casacrew_assistant/src/presentation/crew_task/uimodel/crew_task_state.dart';
import 'package:casacrew_assistant/src/presentation/crew_task/viewmodel/crew_task_viewmodel.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:casacrew_assistant/src/domain/domain.dart';

class MockCrewRepository extends Mock implements CrewRepository {}

class MockDraftRepository extends Mock implements DraftRepository {}

class MockCrewTaskRunner extends Mock implements CrewTaskRunner {}

const _leo = CrewMember(role: CrewRole.clients, name: 'Leo', character: Character.empathetic);
const _home = PropertySubject(title: 'Trilocale', city: 'Catania');
const _topic = TopicSubject(title: 'Consigli');

Draft _draft(String id, DraftSubject subject) => Draft(
  id: id,
  caption: '',
  format: DraftFormat.vertical,
  subject: subject,
);

class CrewTaskViewModelTest extends ViewModelTest<CrewTaskViewModel> {
  late MockConnectivityService connectivity;
  late MockCrewRepository crew;
  late MockDraftRepository drafts;
  late MockCrewTaskRunner runner;

  @override
  void setUpEach() {
    registerFallbackValue(
      const FirstReplyTask(
        draftId: 'x',
        property: _home,
        tone: Character.precise,
        clientName: '',
      ),
    );
    registerFallbackValue(_leo);
    registerFallbackValue(TextOrigin.template);
    connectivity = MockConnectivityService();
    crew = MockCrewRepository();
    drafts = MockDraftRepository();
    runner = MockCrewTaskRunner();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => crew.watchAll()).thenAnswer((_) => Stream.value(const Success([_leo])));
    when(() => drafts.watchAll()).thenAnswer(
      (_) => Stream.value(Success([_draft('a', _topic), _draft('b', _home)])),
    );
    when(() => runner.run(any(), any(), source: any(named: 'source'))).thenAnswer(
      (_) async => const Success(GeneratedText(text: 'Testo', origin: TextOrigin.template)),
    );
  }

  @override
  CrewTaskViewModel createViewModel() => CrewTaskViewModel(crew, drafts, runner, connectivity);

  Future<void> open(CrewTaskKind kind) async {
    vm.deliverArguments(CrewTaskArgs(role: CrewRole.clients, kind: kind));
    await pump();
  }

  @override
  void tests() {
    test('InitCrewTask: membro, tono di partenza e solo gli immobili', () async {
      await open(CrewTaskKind.firstReply);
      final data = vm.state.data!;
      expect(data.member, _leo);
      expect(data.tone, Character.empathetic);
      expect(data.properties.map((p) => p.property), [_home]);
      expect(data.properties.single.draftId, 'b');
      expect(data.propertiesStatus, CrewTaskPropertiesStatus.list);
      expect(data.needsClient, isTrue);
    });

    test('InitCrewTask: senza immobili lo stato è vuoto e non si genera', () async {
      when(() => drafts.watchAll()).thenAnswer((_) => Stream.value(Success([_draft('a', _topic)])));
      await open(CrewTaskKind.visitSheet);
      expect(vm.state.data!.propertiesStatus, CrewTaskPropertiesStatus.empty);
      expect(vm.state.data!.canGenerate, isFalse);
    });

    test('Genera senza nome del cliente: errore sul campo, nessun testo', () async {
      await open(CrewTaskKind.firstReply);
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      expect(vm.state.data!.clientError, isTrue);
      verifyNever(() => runner.run(any(), any(), source: any(named: 'source')));
    });

    test('Genera: comando del tipo giusto con nome, tono e immobile', () async {
      await open(CrewTaskKind.firstReply);
      vm.dispatch(const CrewTaskClientChanged(' Russo '));
      vm.dispatch(const CrewTaskToneChanged(Character.precise));
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();

      final task = verify(() => runner.run(captureAny(), _leo, source: any(named: 'source'))).captured.single as FirstReplyTask;
      expect(task.clientName, 'Russo');
      expect(task.tone, Character.precise);
      expect(task.property, _home);
      expect(task.draftId, 'b');
      expect(vm.state.data!.result?.text, 'Testo');
      expect(vm.state.data!.textRevision, 1);
    });

    test('Cambio di tono con un testo da modello: lo rigenera', () async {
      await open(CrewTaskKind.visitSheet);
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      vm.dispatch(const CrewTaskToneChanged(Character.brilliant));
      await pump();
      verify(() => runner.run(any(), any(), source: any(named: 'source'))).called(2);
      expect(vm.state.data!.textRevision, 2);
    });

    test('Modifica a mano: il testo cambia, la revisione no', () async {
      await open(CrewTaskKind.visitSheet);
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      vm.dispatch(const CrewTaskTextChanged('Mio testo'));
      await pump();
      expect(vm.state.data!.result?.text, 'Mio testo');
      expect(vm.state.data!.textRevision, 1);
    });

    test('Copia: effetto con il testo e messaggio', () async {
      await open(CrewTaskKind.visitSheet);
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      final effects = <Object>[];
      vm.uiEvents.listen(effects.add);
      vm.dispatch(const CrewTaskCopyRequested());
      await pump();
      expect(effects.whereType<CrewTaskCopyEffect>().single.text, 'Testo');
      expect(effects.whereType<MessageEvent>(), hasLength(1));
    });

    test('Errore del generator: niente testo, messaggio di errore', () async {
      when(() => runner.run(any(), any(), source: any(named: 'source'))).thenAnswer((_) async => const Failure(GenericError()));
      await open(CrewTaskKind.visitSheet);
      final effects = <Object>[];
      vm.uiEvents.listen(effects.add);
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      expect(vm.state.data!.result, isNull);
      expect(vm.state.data!.isGenerating, isFalse);
      expect(effects.whereType<MessageEvent>(), hasLength(1));
    });

    test('Fonte di default: modello', () async {
      await open(CrewTaskKind.visitSheet);
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      verify(() => runner.run(any(), any(), source: any(named: 'source', that: equals(TextOrigin.template)))).called(1);
    });

    test('Fonte AI: la passa al runner', () async {
      await open(CrewTaskKind.visitSheet);
      vm.dispatch(const CrewTaskSourceChanged(TextOrigin.ai));
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      verify(() => runner.run(any(), any(), source: any(named: 'source', that: equals(TextOrigin.ai)))).called(1);
    });

    test('Cambiare fonte non rigenera da solo', () async {
      await open(CrewTaskKind.visitSheet);
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      vm.dispatch(const CrewTaskSourceChanged(TextOrigin.ai));
      await pump();
      verify(() => runner.run(any(), any(), source: any(named: 'source'))).called(1);
      expect(vm.state.data!.source, TextOrigin.ai);
    });

    test('Con fonte AI il cambio di tono non rigenera', () async {
      await open(CrewTaskKind.visitSheet);
      vm.dispatch(const CrewTaskSourceChanged(TextOrigin.ai));
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      vm.dispatch(const CrewTaskToneChanged(Character.brilliant));
      await pump();
      verify(() => runner.run(any(), any(), source: any(named: 'source'))).called(1);
    });

    test('AI scelta ma testo da modello: segnala il ripiego', () async {
      await open(CrewTaskKind.visitSheet);
      vm.dispatch(const CrewTaskSourceChanged(TextOrigin.ai));
      vm.dispatch(const CrewTaskGenerateRequested());
      await pump();
      expect(vm.state.data!.aiFellBack, isTrue);
    });

  }
}

void main() => CrewTaskViewModelTest().run();
