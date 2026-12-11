import 'package:casacrew_domain/casacrew_domain.dart';

import 'property_facts.dart';

/// Le frasi che cambiano con il tono ([Character]): apertura e chiusura dei
/// messaggi ai clienti e lo slogan di annunci, post e presentazioni.
///
/// È l'unico punto in cui il tono diventa testo: per ritoccare come "parla"
/// un carattere si cambia qui. La crea [TemplateTaskGenerator.generate].
class CrewVoice {
  const CrewVoice(this.tone);

  final Character tone;

  String opening(String clientName) {
    final name = clientName.trim();
    final greeting = name.isEmpty ? 'Buongiorno' : 'Buongiorno $name';
    return switch (tone) {
      Character.empathetic => '$greeting,\ngrazie di cuore per averci scritto.',
      Character.precise => '$greeting,\nla ringrazio per la richiesta.',
      Character.brilliant =>
        '$greeting,\nche piacere ricevere il suo messaggio!',
    };
  }

  String get closing => switch (tone) {
    Character.empathetic => 'Un caro saluto',
    Character.precise => 'Cordiali saluti',
    Character.brilliant => 'A presto!',
  };

  String tagline(PropertyFacts p) => switch (tone) {
    Character.empathetic => 'Una casa dove sentirsi subito a casa.',
    Character.precise =>
      '${[p.title, if (p.facts.isNotEmpty) p.facts].join(', ')}${p.place}.',
    Character.brilliant => 'Luce, spazio e la voglia di entrarci subito.',
  };
}
