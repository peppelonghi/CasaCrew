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

  @override
  void setUpEach() {
    nano = MockOnDeviceModel();
    drafts = MockDraftRepository();
    crew = MockCrewRepository();
    runner = MockCrewTaskRunner();
    when(() => nano.device()).thenAnswer((_) async => _device);
    when(() => nano.status()).thenAnswer((_) async => OnDeviceStatus.downloadable);
    when(() => drafts.watchAll()).thenAnswer(
      (_) => Stream.value(Success([_draft('a', _topic), _draft('b', _home)])),
    );
    when(() => crew.watchAll()).thenAnswer((_) => Stream.value(const Success([_mia])));
  }

  @override
  NanoProbeViewModel createViewModel() =>
      NanoProbeViewModel(nano, drafts, crew, runner);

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
