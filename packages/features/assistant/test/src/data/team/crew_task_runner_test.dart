import 'package:casacrew_assistant/src/data/team/crew_task_runner_impl.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_assistant/src/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';

const _home = PropertySubject(
  title: 'Trilocale con terrazzo',
  city: 'Catania',
  area: 'Ognina',
  sqm: '95',
  rooms: '3',
  baths: '1',
  price: '239000',
);
const _leo = CrewMember(role: CrewRole.clients, name: 'Leo', character: Character.empathetic);

CrewTask _taskFor(CrewTaskKind kind, {Character tone = Character.empathetic}) =>
    CrewTask.of(kind, draftId: 'd1', property: _home, tone: tone, clientName: 'Sig.ra Russo');

Future<String> _text(CrewTask task) async =>
    (await CrewTaskRunnerImpl.defaults().run(task, _leo)).dataOrNull!.text;

void main() {
  test('ogni attività ha un generator', () {
    expect(CrewTaskRunnerImpl.defaults().kinds, CrewTaskKind.values.toSet());
  });

  test('ogni attività produce un testo da modello, non vuoto', () async {
    for (final kind in CrewTaskKind.values) {
      final result = await CrewTaskRunnerImpl.defaults().run(_taskFor(kind), _leo);
      expect(result.dataOrNull?.text, isNotEmpty, reason: kind.name);
      expect(result.dataOrNull?.origin, TextOrigin.template, reason: kind.name);
    }
  });

  test('i messaggi ai clienti aprono col nome e chiudono col tono', () async {
    final text = await _text(_taskFor(CrewTaskKind.firstReply));
    expect(text, startsWith('Buongiorno Sig.ra Russo,'));
    expect(text, endsWith('Un caro saluto'));
  });

  test('cambiare tono cambia il testo', () async {
    final empathetic = await _text(_taskFor(CrewTaskKind.firstReply));
    final precise = await _text(_taskFor(CrewTaskKind.firstReply, tone: Character.precise));
    expect(precise, isNot(empathetic));
    expect(precise, endsWith('Cordiali saluti'));
  });

  test('dati e prezzo dell\'immobile nel testo', () async {
    final text = await _text(_taskFor(CrewTaskKind.listing));
    expect(text, contains('Trilocale con terrazzo a Ognina, Catania'));
    expect(text, contains('95 m², 3 locali, 1 bagno'));
    expect(text, contains('Prezzo: 239.000 €'));
  });

  test('senza prezzo non scrive "Prezzo:"', () async {
    final task = ListingTask(draftId: 'd2', property: const PropertySubject(title: 'Bilocale', city: 'Catania'), tone: Character.precise);
    expect(await _text(task), isNot(contains('Prezzo')));
  });

  test('un tipo senza generator restituisce un errore', () async {
    final runner = CrewTaskRunnerImpl(const {});
    final result = await runner.run(_taskFor(CrewTaskKind.pitch), _leo);
    expect(result.isFailure, isTrue);
  });

  test('con source AI usa il generator AI dell\'attività', () async {
    final runner = CrewTaskRunnerImpl(
      CrewTaskRunnerImpl.templates,
      ai: {CrewTaskKind.pitch: const _FixedGenerator()},
    );
    final pitch = _taskFor(CrewTaskKind.pitch);
    expect((await runner.run(pitch, _leo, source: TextOrigin.ai)).dataOrNull?.text, 'fisso');
    expect((await runner.run(pitch, _leo)).dataOrNull?.origin, TextOrigin.template);
  });

  test('AI scelta ma attività senza generator AI: testo da modello', () async {
    final runner = CrewTaskRunnerImpl(CrewTaskRunnerImpl.templates);
    final result = await runner.run(_taskFor(CrewTaskKind.listing), _leo, source: TextOrigin.ai);
    expect(result.dataOrNull?.origin, TextOrigin.template);
  });
}

class _FixedGenerator implements TaskGenerator<PitchTask> {
  const _FixedGenerator();

  @override
  Future<Result<GeneratedText>> generate(PitchTask task, CrewMember persona) async =>
      const Success(GeneratedText(text: 'fisso', origin: TextOrigin.ai));
}
