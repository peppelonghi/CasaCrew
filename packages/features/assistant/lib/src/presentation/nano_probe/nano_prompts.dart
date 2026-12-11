import 'package:casacrew_domain/casacrew_domain.dart';
import '../../domain/domain.dart';

/// I prompt della prova Nano.
///
/// Testi su un immobile e post su un argomento usano le stesse istruzioni
/// delle Edge Function `write-property-text` e `write-topic-post`, così Nano
/// e Gemini cloud ricevono lo stesso testo e il confronto è alla pari.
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

  /// Le attività come in `write-property-text` (TASKS): copiare le modifiche
  /// da lì.
  static const _briefs = {
    CrewTaskKind.listing:
        "Annuncio immobiliare per i portali: 80-150 parole, un titolo breve, poi descrizione dell'immobile e prezzo in fondo se c'è.",
    CrewTaskKind.socialPost:
        "Didascalia per un post Instagram/Facebook: una prima frase che aggancia, 2-4 frasi sull'immobile, un invito a scrivere per una visita, poi 3-6 hashtag pertinenti su una riga. Massimo 1200 caratteri. Emoji con misura, al massimo 3.",
    CrewTaskKind.reelScript:
        'Copione di un reel di 30 secondi: 4-5 scene con i secondi (es. 0-5 s), cosa si inquadra e la voce fuori campo.',
    CrewTaskKind.firstReply:
        "Prima risposta a un cliente che ha chiesto informazioni sull'immobile: conferma che è disponibile, riassumi i dati principali e proponi una visita. Breve, adatto a WhatsApp o email.",
    CrewTaskKind.afterVisit:
        "Messaggio al cliente dopo la visita all'immobile: ringrazia, offri risposte su spese, tempi o mutuo, proponi un secondo appuntamento. Breve.",
    CrewTaskKind.priceRequest:
        'Risposta a un cliente che chiede del prezzo: comunica la richiesta se c\'è, spiega che la proprietà valuta proposte motivate e proponi di parlarne. Se il prezzo non c\'è, proponi di parlarne a voce senza inventare cifre.',
    CrewTaskKind.visitSheet:
        'Scheda per il consulente prima della visita: cosa portare, percorso consigliato tra gli ambienti, punti da verificare. Elenco puntato.',
    CrewTaskKind.pitch:
        'Presentazione a voce di circa 60 secondi da dire al cliente durante la visita. Frasi naturali, niente elenchi.',
    CrewTaskKind.buyerQuestions:
        "Domande che il consulente fa all'acquirente per capire le sue esigenze (tempi, mutuo, priorità, decisori). 5-7 domande in elenco. Il nome del cliente serve solo per il titolo.",
  };

  /// Il testo [kind] su [property], scritto da [personaName] con il tono
  /// [tone] (come `write-property-text`). [clientName] solo per le attività
  /// verso un cliente.
  static String propertyText(
    CrewTaskKind kind,
    PropertySubject property,
    Character tone, {
    required String personaName,
    String clientName = '',
  }) => [
    'Sei $personaName, membro della squadra di un consulente immobiliare '
        'italiano. Scrivi testi che il consulente rivede e usa a nome suo.',
    'Tono: ${_tones[tone]}',
    'Scrivi in italiano. Restituisci solo il testo richiesto, senza titoli come '
        '«Ecco il testo», senza markdown e senza virgolette intorno.',
    "Usa solo i dati dell'immobile forniti: non inventare prezzi, metrature, "
        'indirizzi, piani o dotazioni. Se un dato manca, non citarlo.',
    if (kind.needsClient) 'Dai del lei al cliente.',
    '',
    'Attività: ${_briefs[kind]}',
    if (kind.needsClient && clientName.trim().isNotEmpty) ...[
      '',
      'Cliente: ${clientName.trim()}',
    ],
    '',
    "Dati dell'immobile:\n${facts(property)}",
  ].join('\n');

  /// Gli argomenti come in `write-topic-post` (TOPICS).
  static const _topics = {
    DraftTopic.curiosita:
        'Curiosità sul mondo della casa e del mercato immobiliare',
    DraftTopic.consigliVendita: 'Consigli per chi vende casa',
    DraftTopic.consigliAcquisto: 'Consigli per chi compra casa',
  };

  /// Il post su un argomento (come `write-topic-post`). Nano non restituisce
  /// JSON in modo affidabile: scrive tre righe con le etichette, che
  /// [parseTopicPost] separa.
  static String topicPost(DraftTopic topic, String brief, Character tone) => [
    'Prepari post social per un consulente immobiliare italiano, che li '
        'rivede e li pubblica a nome suo.',
    'Tono: ${_tones[tone]}',
    'Argomento del post: ${_topics[topic]}. Resta su questo argomento.',
    'Scrivi in italiano tre campi: il titolo sulla grafica (massimo 90 '
        'caratteri, breve e chiaro); il testo breve sulla grafica (massimo 240 '
        'caratteri); la didascalia per Instagram/Facebook (massimo 2200 '
        'caratteri): una prima frase che aggancia, il contenuto, un invito a '
        'scrivere al consulente, poi 3-6 hashtag pertinenti su una riga. Emoji '
        'con misura, al massimo 3.',
    'Non inventare numeri, statistiche, leggi, prezzi o risultati. Niente '
        'markdown. Non aggiungere firma, nomi o contatti: la firma è nella '
        'grafica.',
    'Rispondi esattamente in questo formato, senza altro testo:',
    'TITOLO: <titolo>',
    'TESTO: <testo breve>',
    'DIDASCALIA: <didascalia>',
    '',
    'Richiesta: ${brief.trim()}',
  ].join('\n');

  /// Titolo, testo e didascalia dalla risposta di Nano, o `null` se le
  /// etichette non ci sono.
  static ({String title, String text, String caption})? parseTopicPost(
    String answer,
  ) {
    final match = RegExp(
      r'TITOLO:\s*(.*?)\s*TESTO:\s*(.*?)\s*DIDASCALIA:\s*(.*)',
      dotAll: true,
      caseSensitive: false,
    ).firstMatch(answer);
    if (match == null) return null;
    final title = match.group(1)!.trim();
    final caption = match.group(3)!.trim();
    if (title.isEmpty || caption.isEmpty) return null;
    return (title: title, text: match.group(2)!.trim(), caption: caption);
  }

  /// Il post come si mostra nel confronto.
  static String formatTopicPost(String title, String text, String caption) =>
      'Titolo: $title\n\nTesto: $text\n\nDidascalia:\n$caption';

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
