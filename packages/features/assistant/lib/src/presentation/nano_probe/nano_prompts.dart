import 'package:casacrew_domain/casacrew_domain.dart';
import '../../domain/domain.dart';

/// I prompt della prova Nano.
///
/// Il post usa le stesse istruzioni di `write-property-text` (Edge Function), così
/// Nano e Gemini cloud ricevono lo stesso testo e il confronto è alla pari.
/// Nano non ha istruzioni di sistema stabili: vanno in testa al prompt.
abstract final class NanoPrompts {
  static const _tones = {
    Character.precise:
        'Preciso: frasi chiare e concrete, dati in evidenza, niente enfasi.',
    Character.empathetic:
        'Empatico: caldo e attento alle persone, senza essere sdolcinato.',
    Character.brilliant:
        'Brillante: vivace e con energia, qualche immagine evocativa, senza esagerare.',
  };

  /// Il tono come lo legge il modello.
  static String toneLabel(Character tone) => _tones[tone]!;

  static const _socialPostBrief =
      'Didascalia per un post Instagram/Facebook: una prima frase che aggancia, '
      "2-4 frasi sull'immobile, un invito a scrivere per una visita, poi 3-6 "
      'hashtag pertinenti su una riga. Massimo 1200 caratteri. Emoji con misura, '
      'al massimo 3.';

  /// Il post social di [property] con il tono [tone] (come `write-property-text`).
  static String socialPost(PropertySubject property, Character tone) => [
    'Sei un membro della squadra di un consulente immobiliare italiano. '
        'Scrivi testi che il consulente rivede e usa a nome suo.',
    'Tono: ${_tones[tone]}',
    'Scrivi in italiano. Restituisci solo il testo richiesto, senza titoli come '
        '«Ecco il testo», senza markdown e senza virgolette intorno.',
    "Usa solo i dati dell'immobile forniti: non inventare prezzi, metrature, "
        'indirizzi, piani o dotazioni. Se un dato manca, non citarlo.',
    '',
    'Attività: $_socialPostBrief',
    '',
    "Dati dell'immobile:\n${facts(property)}",
  ].join('\n');

  /// Le etichette che Nano può restituire nella classificazione.
  static const labels = [
    ...['listing', 'socialPost', 'reelScript', 'firstReply', 'afterVisit'],
    ...['priceRequest', 'visitSheet', 'pitch', 'buyerQuestions'],
    'graphic',
    'topicPost',
    'help',
    'other',
  ];

  /// Classifica [sentence] in una sola etichetta di [labels].
  static String classify(String sentence) => '''
Sei l'assistente di un consulente immobiliare italiano. Classifica la richiesta in UNA sola etichetta.

Etichette:
listing = annuncio/descrizione dell'immobile per i portali
socialPost = didascalia di un post social su un immobile
reelScript = copione di un video/reel
firstReply = prima risposta a un cliente che chiede informazioni
afterVisit = messaggio al cliente dopo una visita
priceRequest = risposta a un cliente che chiede il prezzo
visitSheet = scheda/promemoria per la visita
pitch = presentazione a voce dell'immobile durante la visita
buyerQuestions = domande da fare all'acquirente
graphic = grafica, locandina o immagine dell'immobile
topicPost = post su un argomento generale (consigli, mutuo, mercato), non su un immobile
help = saluti, ringraziamenti, domande su come funziona l'app o su chi è l'assistente
other = nessuna delle precedenti

Se la richiesta nega qualcosa («non un post, un reel»), conta solo quello che vuole.
Rispondi solo con l'etichetta, senza altro testo.

Richiesta: $sentence
Etichetta:''';

  /// L'etichetta trovata nella risposta di Nano, o `?` se non è valida.
  static String parseLabel(String answer) {
    final word = answer.trim().split(RegExp(r'\s+')).firstOrNull ?? '';
    final clean = word.replaceAll(RegExp(r'[^A-Za-z]'), '');
    return labels.firstWhere(
      (l) => l.toLowerCase() == clean.toLowerCase(),
      orElse: () => '?',
    );
  }

  /// L'etichetta dell'interprete locale, per il confronto.
  static String localLabel(TaskInterpretation result) => switch (result) {
    TaskMatch(:final kind) => kind.name,
    TaskChoices(:final kinds) => 'scelta: ${kinds.map((k) => k.name).join('/')}',
    GraphicMatch() => 'graphic',
    TopicPostMatch() => 'topicPost',
    HelpMatch() => 'help',
    TaskUnresolved() => 'non capito',
  };

  /// Le frasi della prova: alcune che il locale capisce, altre no.
  static const sentences = [
    'Scrivi un post Instagram per il trilocale',
    'Non fare un post, voglio un reel',
    'Prepara un annuncio per il portale',
    'Rispondi a Marco che chiede il prezzo',
    'Prepara un contenuto per la visita',
    'Dopo la visita, scrivi al cliente',
    'Fammi la grafica del bilocale',
    'Scrivimi un post con consigli per chi vende casa',
    'Come funziona il Team?',
    'Mi serve qualcosa da mandare a chi ha visto la villa ieri',
    'Il signor Bianchi vuole sapere quanto costa la mansarda',
    'Cosa dico domani quando faccio vedere la casa?',
    'Buttami giù due righe per Immobiliare.it',
    'Un video breve per mostrare il terrazzo',
    'Che domande faccio alla coppia che viene sabato?',
    'Una locandina da appendere in vetrina',
    'Parlami del mercato immobiliare a Catania per un post',
    'Ciao Platinotto',
    'Mi aiuti a rispondere a una mail di una signora interessata?',
    'Devo preparare la visita di domani, cosa porto?',
  ];

  /// I dati dell'immobile che finiscono nel prompt (gli stessi del cloud).
  static String facts(PropertySubject p) {
    final lines = [
      if (p.title.trim().isNotEmpty) 'Titolo: ${p.title.trim()}',
      if (p.contract != null)
        'Contratto: ${p.contract == ListingContract.rent ? 'affitto' : 'vendita'}',
      if ([p.area, p.city].any((v) => (v ?? '').trim().isNotEmpty))
        'Luogo: ${[p.area, p.city].where((v) => (v ?? '').trim().isNotEmpty).join(', ')}',
      if ((p.sqm ?? '').trim().isNotEmpty) 'Superficie: ${p.sqm} m²',
      if ((p.rooms ?? '').trim().isNotEmpty) 'Locali: ${p.rooms}',
      if ((p.baths ?? '').trim().isNotEmpty) 'Bagni: ${p.baths}',
      if ((p.price ?? '').trim().isNotEmpty) 'Prezzo: ${p.price} €',
    ];
    return lines.isEmpty ? 'Nessun dato compilato.' : lines.join('\n');
  }
}
