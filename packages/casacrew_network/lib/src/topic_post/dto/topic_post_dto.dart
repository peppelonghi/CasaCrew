/// Richiesta a `write-topic-post`: un post su un argomento, senza bozza.
///
/// [topic] e [tone] sono i nomi degli enum del dominio (`DraftTopic.name`,
/// `Character.name`). Per Rigenera: [previous] è il post da rivedere e
/// [change] cosa cambiare.
class TopicPostRequestDto {
  const TopicPostRequestDto({
    required this.requestId,
    required this.topic,
    required this.brief,
    required this.tone,
    this.previous,
    this.change,
  });

  /// Uuid nuovo a ogni richiesta (per i log).
  final String requestId;
  final String topic;
  final String brief;
  final String tone;
  final TopicPostDto? previous;
  final String? change;

  Map<String, dynamic> toJson() => {
    'request_id': requestId,
    'topic': topic,
    'brief': brief,
    'tone': tone,
    if (previous != null && change != null)
      'revise': {...previous!.toJson()..remove('topic'), 'change': change},
  };
}

/// Il post: argomento (lo stesso inviato), titolo, testo breve, didascalia.
class TopicPostDto {
  const TopicPostDto({
    required this.topic,
    required this.title,
    required this.text,
    required this.caption,
  });

  final String topic;
  final String title;
  final String text;
  final String caption;

  factory TopicPostDto.fromJson(Map<String, dynamic> json) =>
      TopicPostDto(
        topic: json['topic'] as String? ?? '',
        title: json['title'] as String? ?? '',
        text: json['text'] as String? ?? '',
        caption: json['caption'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
    'topic': topic,
    'title': title,
    'text': text,
    'caption': caption,
  };
}
