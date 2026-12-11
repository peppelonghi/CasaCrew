import 'package:equatable/equatable.dart';
import 'draft.dart';

/// Un post su un argomento scritto dall'AI (Platinotto o «Crea con l'AI» in
/// Contenuti social): argomento, titolo, testo breve e didascalia. Diventa
/// una bozza [TopicSubject] con [toDraft].
class TopicPost extends Equatable {
  const TopicPost({
    required this.topic,
    required this.title,
    required this.body,
    required this.caption,
  });

  final DraftTopic topic;

  /// Titolo della grafica, al massimo [DraftLimits.topicTitle] caratteri.
  final String title;

  /// Testo breve sulla grafica, al massimo [DraftLimits.topicBody] caratteri.
  final String body;

  /// Didascalia del post.
  final String caption;

  /// La bozza nuova (id vuoto) da aprire nel tab Post: si salva lì, dove si
  /// genera anche l'immagine.
  Draft toDraft() => Draft(
    id: '',
    caption: caption,
    format: DraftFormat.vertical,
    subject: TopicSubject(
      topic: topic,
      title: _cut(title, DraftLimits.topicTitle),
      body: _cut(body, DraftLimits.topicBody),
    ),
  );

  static String _cut(String value, int max) =>
      value.length <= max ? value : value.substring(0, max).trimRight();

  /// Per i log: argomento e titolo, senza i testi lunghi.
  @override
  String toString() => 'TopicPost(${topic.name}, "$title")';

  @override
  List<Object?> get props => [topic, title, body, caption];
}
