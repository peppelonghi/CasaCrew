import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_on_device_ai/casacrew_on_device_ai.dart';
import 'package:casacrew_assistant/src/domain/domain.dart';
import 'package:casacrew_assistant/src/presentation/nano_probe/event/nano_probe_event.dart';
import 'package:casacrew_assistant/src/presentation/nano_probe/nano_prompts.dart';
import 'package:casacrew_assistant/src/presentation/nano_probe/uimodel/nano_probe_state.dart';
import 'package:casacrew_assistant/src/presentation/nano_probe/viewmodel/nano_probe_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockOnDeviceModel extends Mock implements OnDeviceModel {}

class MockDraftRepository extends Mock implements DraftRepository {}

class MockCrewRepository extends Mock implements CrewRepository {}

class MockCrewTaskRunner extends Mock implements CrewTaskRunner {}

class MockTopicPostRepository extends Mock implements TopicPostRepository {}

const _device = OnDeviceInfo(label: 'motorola razr 60 ultra · Android SDK 35');
const _mia = CrewMember(
  role: CrewRole.marketing,
  name: 'Mia',
  character: Character.empathetic,
);
const _home = PropertySubject(title: 'Trilocale', city: 'Catania');
const _topic = TopicSubject(title: 'Consigli');

Draft _draft(String id, DraftSubject subject) => Draft(
  id: id,
  caption: '',
  format: DraftFormat.vertical,
  subject: subject,
);

class NanoProbeViewModelTest extends ViewModelTest<NanoProbeViewModel> {
  late MockOnDeviceModel nano;
  late MockDraftRepository drafts;
  late MockCrewRepository crew;
  late MockCrewTaskRunner runner;
  late MockTopicPostRepository topicPosts;

  @override
  void setUpEach() {
    nano = MockOnDeviceModel();
    drafts = MockDraftRepository();
    crew = MockCrewRepository();
    runner = MockCrewTaskRunner();
    topicPosts = MockTopicPostRepository();
    registerFallbackValue(
      CrewTask.of(
        CrewTaskKind.listing,
        draftId: 'x',
        property: _home,
        tone: Character.precise,
      ),
    );
    registerFallbackValue(_mia);
    registerFallbackValue(TextOrigin.template);
    registerFallbackValue(DraftTopic.curiosita);
    registerFallbackValue(Character.precise);
    when(() => nano.device()).thenAnswer((_) async => _device);
    when(() => nano.status()).thenAnswer((_) async => OnDeviceStatus.downloadable);
    when(() => drafts.watchAll()).thenAnswer(
      (_) => Stream.value(Success([_draft('a', _topic), _draft('b', _home)])),
    );
    when(() => crew.watchAll()).thenAnswer((_) => Stream.value(const Success([_mia])));
  }

  @override
  NanoProbeViewModel createViewModel() =>
      NanoProbeViewModel(nano, drafts, crew, runner, topicPosts);

  @override
  void tests() {
    test('InitNanoProbe: dispositivo, stato, tono del Marketing, solo immobili e frasi', () async {
      await pump();

      final data = vm.state.data!;
      expect(data.device, _device);
      expect(data.status, OnDeviceStatus.downloadable);
      expect(data.tone, Character.empathetic);
      expect(data.properties.map((p) => p.draftId), ['b']);
      expect(data.rows, hasLength(NanoPrompts.sentences.length));
    });

    test('NanoDownloadRequested: segue gli eventi e poi ricontrolla lo stato', () async {
      await pump();
      when(() => nano.download()).thenAnswer(
        (_) => Stream.fromIterable(const [
          OnDeviceDownloadEvent(OnDeviceDownloadPhase.started),
          OnDeviceDownloadEvent(OnDeviceDownloadPhase.progress, bytes: 1024),
          OnDeviceDownloadEvent(OnDeviceDownloadPhase.completed),
        ]),
      );
      when(() => nano.status()).thenAnswer((_) async => OnDeviceStatus.available);

      vm.dispatch(const NanoDownloadRequested());
      await pump();

      final data = vm.state.data!;
      expect(data.download?.phase, OnDeviceDownloadPhase.completed);
      expect(data.download?.bytes, 1024);
      expect(data.status, OnDeviceStatus.available);
    });

    test('NanoStatusRefreshRequested: aggiorna lo stato', () async {
      await pump();
      when(() => nano.status()).thenAnswer((_) async => OnDeviceStatus.downloading);

      vm.dispatch(const NanoStatusRefreshRequested());
      await pump();

      expect(vm.state.data!.status, OnDeviceStatus.downloading);
      expect(vm.state.data!.isCheckingStatus, isFalse);
    });

    test('NanoTabChanged: cambia scheda', () async {
      await pump();

      vm.dispatch(const NanoTabChanged(NanoProbeTab.sentences));
      await pump();

      expect(vm.state.data!.tab, NanoProbeTab.sentences);
    });

    test('testi immobile: attività verso un cliente, con persona del ruolo e nome del cliente', () async {
      await pump();
      when(() => nano.status()).thenAnswer((_) async => OnDeviceStatus.available);
      vm.dispatch(const NanoStatusRefreshRequested());
      await pump();
      when(() => nano.generate(any(), temperature: any(named: 'temperature')))
          .thenAnswer(
        (_) async => const OnDeviceResult(text: 'Testo Nano', elapsed: Duration.zero),
      );
      when(() => runner.run(any(), any(), source: any(named: 'source')))
          .thenAnswer(
        (_) async => const Success(
          GeneratedText(text: 'Testo', origin: TextOrigin.template),
        ),
      );

      vm.dispatch(const NanoTaskChanged(CrewTaskKind.firstReply));
      vm.dispatch(const NanoClientNameChanged('Sig.ra Russo'));
      vm.dispatch(const NanoPostRequested());
      await pump();

      final prompt = verify(
        () => nano.generate(captureAny(), temperature: any(named: 'temperature')),
      ).captured.single as String;
      // Nella squadra c'è solo Mia: il ruolo Clienti usa Leo.
      expect(prompt, contains('Sei Leo'));
      expect(prompt, contains('Dai del lei al cliente.'));
      expect(prompt, contains('Cliente: Sig.ra Russo'));
      final member = verify(
        () => runner.run(any(), captureAny(), source: any(named: 'source')),
      ).captured.first as CrewMember;
      expect(member.role, CrewRole.clients);
      expect(vm.state.data!.posts.keys, containsAll(NanoSource.values));
    });

    test('post argomento: Nano a tre righe e cloud, a confronto', () async {
      await pump();
      when(() => nano.status()).thenAnswer((_) async => OnDeviceStatus.available);
      vm.dispatch(const NanoStatusRefreshRequested());
      await pump();
      when(() => nano.generate(any(), temperature: any(named: 'temperature')))
          .thenAnswer(
        (_) async => const OnDeviceResult(
          text: 'TITOLO: Vendere bene\nTESTO: Tre errori\nDIDASCALIA: Ecco cosa evitare',
          elapsed: Duration.zero,
        ),
      );
      when(
        () => topicPosts.write(
          topic: any(named: 'topic'),
          brief: any(named: 'brief'),
          tone: any(named: 'tone'),
        ),
      ).thenAnswer(
        (_) async => const Success(
          TopicPost(
            topic: DraftTopic.consigliVendita,
            title: 'Titolo cloud',
            body: 'Testo cloud',
            caption: 'Didascalia cloud',
          ),
        ),
      );

      vm.dispatch(const NanoTopicChanged(DraftTopic.consigliVendita));
      vm.dispatch(const NanoBriefChanged('tre errori da evitare quando vendi'));
      vm.dispatch(const NanoTopicPostRequested());
      await pump();

      final posts = vm.state.data!.topicPosts;
      expect(posts[NanoSource.nano]?.text, contains('Titolo: Vendere bene'));
      expect(posts[NanoSource.nano]?.note, isNull);
      expect(posts[NanoSource.cloud]?.text, contains('Didascalia cloud'));
      expect(posts.containsKey(NanoSource.template), isFalse);
      verify(
        () => topicPosts.write(
          topic: DraftTopic.consigliVendita,
          brief: 'tre errori da evitare quando vendi',
          tone: Character.empathetic,
        ),
      ).called(1);
    });

    test('post argomento: senza testo non parte', () async {
      await pump();

      vm.dispatch(const NanoTopicPostRequested());
      await pump();

      verifyNever(
        () => topicPosts.write(
          topic: any(named: 'topic'),
          brief: any(named: 'brief'),
          tone: any(named: 'tone'),
        ),
      );
    });

    test('parseTopicPost: formato non rispettato → null', () {
      expect(NanoPrompts.parseTopicPost('Ecco un post bellissimo'), isNull);
      final parsed = NanoPrompts.parseTopicPost(
        'TITOLO: A\nTESTO: B\nDIDASCALIA: C\n#casa',
      );
      expect(parsed?.title, 'A');
      expect(parsed?.text, 'B');
      expect(parsed?.caption, 'C\n#casa');
    });

    test('NanoProbeBackRequested: torna indietro', () async {
      await pump();
      final effects = <Object>[];
      vm.uiEvents.listen(effects.add);

      vm.dispatch(const NanoProbeBackRequested());
      await pump();

      expect(effects.whereType<NavigationEffect>().single.type, NavigationType.pop);
    });
  }
}

void main() => NanoProbeViewModelTest().run();
