import 'package:casacrew_core/casacrew_core.dart' show casacrewPrint;
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';

import '../../domain/domain.dart';

/// [CaptionWriter] sopra il motore del Team: la didascalia del post
/// ([CrewTaskKind.socialPost]) scritta dall'AI (`write-property-text`), con il
/// profilo del Marketing come persona e il tono scelto dal consulente.
///
/// Se l'AI non risponde, il runner usa il testo a modello: si restituisce
/// comunque, e il log lo dice.
@LazySingleton(as: CaptionWriter)
class CaptionWriterImpl implements CaptionWriter {
  CaptionWriterImpl(this._runner, this._crew);

  final CrewTaskRunner _runner;
  final CrewRepository _crew;

  @override
  Future<Result<String>> write(Draft draft, Character tone) async {
    final subject = draft.subject;
    if (subject is! PropertySubject || draft.id.isEmpty) {
      _log('ignorato: bozza ${draft.id} non è un immobile salvato');
      return const Failure(GenericError('not_a_saved_property'));
    }
    final crew = (await _crew.watchAll().first).dataOrNull ?? const [];
    final marketing = crew
            .where((m) => m.role == CrewRole.marketing)
            .firstOrNull ??
        CrewMember(role: CrewRole.marketing, name: 'Marketing', character: tone);
    final task = CrewTask.of(
      CrewTaskKind.socialPost,
      draftId: draft.id,
      property: subject,
      tone: tone,
    );
    final watch = Stopwatch()..start();
    _log('→ didascalia ${draft.id} tono=${tone.name}');
    final result = await _runner.run(task, marketing, source: TextOrigin.ai);
    switch (result) {
      case Success(data: final text):
        _log('← ${draft.id} in ${watch.elapsedMilliseconds} ms '
            '${text.origin == TextOrigin.ai ? 'AI' : 'MODELLO (l\'AI non ha risposto)'} '
            '${text.text.length} car.');
        return Success(text.text);
      case Failure(:final error):
        _log('← ${draft.id} errore in ${watch.elapsedMilliseconds} ms: ${error.message}');
        return Failure(error);
    }
  }

  static void _log(String message) =>
      casacrewPrint('[CaptionWriter] $message');
}
