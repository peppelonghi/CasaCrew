import 'package:casacrew_assistant/src/domain/domain.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart' hide Answer;

class MockDraftRepository extends Mock implements DraftRepository {}

const _home = PropertySubject(title: 'Trilocale', city: 'Catania');

Draft _draft({String caption = ''}) => Draft(
  id: 'd1',
  caption: caption,
  format: DraftFormat.vertical,
  subject: _home,
);

void main() {
  late MockDraftRepository drafts;
  late SaveCaption saveCaption;

  setUpAll(() => registerFallbackValue(_draft()));

  setUp(() {
    drafts = MockDraftRepository();
    saveCaption = SaveCaption(drafts);
    when(() => drafts.update(any())).thenAnswer((_) async => const Success(null));
  });

  test('salva il testo pulito come didascalia della bozza', () async {
    final result = await saveCaption(_draft(), '  Nuova didascalia  ');

    final saved = verify(() => drafts.update(captureAny())).captured.single as Draft;
    expect(saved.caption, 'Nuova didascalia');
    expect(result.dataOrNull?.caption, 'Nuova didascalia');
  });

  test('taglia a 2200 caratteri', () async {
    await saveCaption(_draft(), 'a' * 2500);

    final saved = verify(() => drafts.update(captureAny())).captured.single as Draft;
    expect(saved.caption.length, SaveCaption.maxLength);
  });

  test('testo vuoto: niente salvataggio', () async {
    final result = await saveCaption(_draft(), '   ');

    expect(result, isA<Failure<Draft>>());
    verifyNever(() => drafts.update(any()));
  });

  test("errore del repository: lo restituisce", () async {
    when(() => drafts.update(any())).thenAnswer((_) async => const Failure(GenericError()));

    final result = await saveCaption(_draft(), 'Testo');

    expect(result, isA<Failure<Draft>>());
  });

  test('conferma solo se c\'è già una didascalia diversa', () {
    expect(SaveCaption.needsConfirmation(_draft(), 'Testo'), isFalse);
    expect(SaveCaption.needsConfirmation(_draft(caption: 'Testo'), ' Testo '), isFalse);
    expect(SaveCaption.needsConfirmation(_draft(caption: 'Vecchia'), 'Testo'), isTrue);
  });
}
