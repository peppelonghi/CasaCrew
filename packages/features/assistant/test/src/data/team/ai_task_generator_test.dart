import 'package:casacrew_assistant/src/data/team/ai_task_generator.dart';
import 'package:casacrew_assistant/src/data/team/template_generators.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_assistant/src/domain/domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockPropertyTextApiClient extends Mock implements PropertyTextApiClient {}

class MockDraftRepository extends Mock implements DraftRepository {}

const _home = PropertySubject(title: 'Trilocale', city: 'Catania', price: '239000');
const _mia = CrewMember(role: CrewRole.marketing, name: 'Mia', character: Character.brilliant);
const _post = SocialPostTask(draftId: 'd1', property: _home, tone: Character.brilliant);
const _reply = FirstReplyTask(
  draftId: 'd1',
  property: _home,
  tone: Character.precise,
  clientName: 'Russo',
);

Draft _draft(DraftSyncState state) => Draft(
  id: 'd1',
  caption: '',
  format: DraftFormat.vertical,
  subject: _home,
  syncState: state,
);

void main() {
  late MockPropertyTextApiClient api;
  late MockDraftRepository drafts;

  setUpAll(() {
    registerFallbackValue(
      const PropertyTextRequestDto(
        requestId: '',
        draftId: '',
        kind: '',
        tone: '',
        personaName: '',
        personaCharacter: '',
      ),
    );
  });

  setUp(() {
    api = MockPropertyTextApiClient();
    drafts = MockDraftRepository();
    when(() => drafts.watchAll()).thenAnswer(
      (_) => Stream.value(Success([_draft(DraftSyncState.synced)])),
    );
    when(() => drafts.refresh()).thenAnswer((_) async => const Success(null));
    when(() => api.generate(any())).thenAnswer(
      (_) async => const PropertyTextResponseDto(text: '  Testo AI  '),
    );
  });

  AiTaskGenerator<SocialPostTask> postGenerator() =>
      AiTaskGenerator(api, drafts, fallback: const SocialPostTemplateGenerator());

  test('bozza sincronizzata: testo dell\'AI, ripulito', () async {
    final result = await postGenerator().generate(_post, _mia);
    expect(result.dataOrNull, const GeneratedText(text: 'Testo AI', origin: TextOrigin.ai));
  });

  test('manda solo id della bozza, tipo, tono e persona', () async {
    await postGenerator().generate(_post, _mia);
    final request = verify(() => api.generate(captureAny())).captured.single
        as PropertyTextRequestDto;
    expect(request.draftId, 'd1');
    expect(request.kind, 'socialPost');
    expect(request.tone, 'brilliant');
    expect(request.personaName, 'Mia');
    expect(request.personaCharacter, 'brilliant');
    expect(request.clientName, isNull);
    expect(request.requestId, isNotEmpty);
    verifyNever(() => drafts.refresh());
  });

  test('attività per un cliente: manda anche il nome', () async {
    final generator = AiTaskGenerator<FirstReplyTask>(
      api,
      drafts,
      fallback: const FirstReplyTemplateGenerator(),
    );
    await generator.generate(_reply, _mia);
    final request = verify(() => api.generate(captureAny())).captured.single
        as PropertyTextRequestDto;
    expect(request.clientName, 'Russo');
  });

  test('bozza in coda: la invia e poi chiama l\'AI', () async {
    var calls = 0;
    when(() => drafts.watchAll()).thenAnswer(
      (_) => Stream.value(
        Success([_draft(calls++ == 0 ? DraftSyncState.pending : DraftSyncState.synced)]),
      ),
    );
    final result = await postGenerator().generate(_post, _mia);
    verify(() => drafts.refresh()).called(1);
    expect(result.dataOrNull?.origin, TextOrigin.ai);
  });

  test('bozza che non arriva al server: testo da modello, AI non chiamata', () async {
    when(() => drafts.watchAll()).thenAnswer(
      (_) => Stream.value(Success([_draft(DraftSyncState.pending)])),
    );
    final result = await postGenerator().generate(_post, _mia);
    expect(result.dataOrNull?.origin, TextOrigin.template);
    verifyNever(() => api.generate(any()));
  });

  test('errore dell\'AI: testo da modello', () async {
    when(() => api.generate(any())).thenThrow(
      FunctionException(status: 502, details: {'error': 'provider_error'}),
    );
    final result = await postGenerator().generate(_post, _mia);
    expect(result.dataOrNull?.origin, TextOrigin.template);
    expect(result.dataOrNull?.text, isNotEmpty);
  });

  test('risposta vuota: testo da modello', () async {
    when(() => api.generate(any())).thenAnswer(
      (_) async => const PropertyTextResponseDto(text: '   '),
    );
    final result = await postGenerator().generate(_post, _mia);
    expect(result.dataOrNull?.origin, TextOrigin.template);
  });
}
