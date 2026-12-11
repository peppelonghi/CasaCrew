import 'package:equatable/equatable.dart';
import '../domain.dart';

/// Chi scrive un testo: il modello (generator a template, offline) o l'AI.
///
/// Serve due volte: come scelta del consulente ([CrewTaskRunner.run],
/// `source`) e come origine vera del testo ([GeneratedText.origin]), che la UI
/// mostra nell'etichetta sopra il testo.
enum TextOrigin { template, ai }

/// Il risultato di un [TaskGenerator]: il testo e la sua origine.
///
/// La schermata Attività lo mostra in un campo modificabile; le modifiche a
/// mano sostituiscono [text] e lasciano [origin] com'era.
class GeneratedText extends Equatable {
  const GeneratedText({required this.text, required this.origin});

  final String text;
  final TextOrigin origin;

  @override
  List<Object?> get props => [text, origin];
}
