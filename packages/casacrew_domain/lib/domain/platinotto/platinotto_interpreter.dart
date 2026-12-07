import '../models/crew_task.dart';
import 'task_interpretation.dart';

/// Interprete locale: dalla frase al task, senza rete e senza costi.
///
/// Funzione pura: stessa frase, stesso risultato. Si chiama solo sul messaggio
/// inviato, mai durante la digitazione o sui risultati parziali della voce.
abstract interface class PlatinottoInterpreter {
  TaskInterpretation interpret(String text);
}

/// Riconosce richieste comuni senza inviare testo o audio al server.
///
/// Le espressioni del catalogo sono indizi di un'attività, non comandi:
/// devono accompagnarsi a una richiesta di creare/preparare un contenuto.
/// Quando gli indizi non bastano, il manager usa la Edge Function AI.
final class RuleBasedPlatinottoInterpreter implements PlatinottoInterpreter {
  const RuleBasedPlatinottoInterpreter();

  static const _visitChoices = [
    CrewTaskKind.visitSheet,
    CrewTaskKind.pitch,
    CrewTaskKind.buyerQuestions,
  ];

  // Espressioni pronunciate dagli agenti, oltre ai nomi delle card del Team.
  // Le varianti verbali sono gestite da _request; aggiungere qui gli oggetti
  // delle richieste che emergono nell'uso reale.
  static const _phrases = <CrewTaskKind, List<String>>{
    CrewTaskKind.listing: [
      'annuncio',
      'annuncio immobiliare',
      'annuncio di vendita',
      'annuncio di affitto',
      'testo dell annuncio',
      'testo per l annuncio',
      'descrizione dell immobile',
      'descrizione della casa',
      'descrizione per il portale',
      'scheda annuncio',
      'testo per immobiliare it',
    ],
    CrewTaskKind.socialPost: [
      'post',
      'post social',
      'post instagram',
      'post facebook',
      'contenuto social',
      'contenuto per i social',
      'testo per instagram',
      'testo per facebook',
      'didascalia social',
      'caption',
      'didascalia del post',
      'contenuto linkedin',
    ],
    CrewTaskKind.reelScript: [
      'reel',
      'reels',
      'script reel',
      'copione reel',
      'script video',
      'copione video',
      'video breve',
      'video per instagram',
      'testo da dire nel video',
      'scaletta per il reel',
    ],
    CrewTaskKind.firstReply: [
      'prima risposta',
      'primo messaggio al cliente',
      'prima risposta al cliente',
      'risposta al primo contatto',
      'risposta a un nuovo contatto',
      'messaggio di primo contatto',
      'risposta a chi e interessato',
      'risposta iniziale',
    ],
    CrewTaskKind.afterVisit: [
      'dopo la visita',
      'dopo una visita',
      'messaggio dopo la visita',
      'risposta dopo la visita',
      'follow up visita',
      'followup visita',
      'ringraziamento per la visita',
      'ricontattare dopo la visita',
      'messaggio post visita',
    ],
    CrewTaskKind.priceRequest: [
      'richiesta di prezzo',
      'richiesta del prezzo',
      'risposta sul prezzo',
      'risposta alla richiesta di prezzo',
      'cliente chiede il prezzo',
      'cliente chiede quanto costa',
      'chiede il prezzo',
      'chiede quanto costa',
      'rispondere sul prezzo',
      'rispondo sul prezzo',
    ],
    CrewTaskKind.visitSheet: [
      'scheda visita',
      'scheda per la visita',
      'scheda della visita',
      'checklist visita',
      'checklist per la visita',
      'promemoria per la visita',
      'scheda da usare durante la visita',
      'scheda per mostrare la casa',
    ],
    CrewTaskKind.pitch: [
      'pitch',
      'pitch di visita',
      'presentazione dell immobile',
      'presentazione della casa',
      'presentazione per la visita',
      'discorso per la visita',
      'cosa dire durante la visita',
      'come presento l immobile',
      'come presento la casa',
      'come presentare la casa',
    ],
    CrewTaskKind.buyerQuestions: [
      'domande per l acquirente',
      'domande da fare all acquirente',
      'domande per il compratore',
      'domande da fare al cliente',
      'domande durante la visita',
      'domande per capire cosa cerca',
      'domande da porre all acquirente',
      'domande per chi visita',
    ],
  };

  static final _request = RegExp(
    r'\b(?:fai|fammi|fare|facciamo|crea\w*|scriv\w*|prepar\w*|'
    r'propon\w*|genera\w*|rispond\w*|butta giu|mi serv\w*|'
    r'vorrei|voglio|avrei bisogno|ho bisogno|aiutami|come rispondo|'
    r'come presento|come posso presentare)\b',
  );
  static final _genericVisit = RegExp(
    r'\b(?:contenuto|testo|materiale|qualcosa)\b.*\b(?:per la visita|durante la visita)\b',
  );
  static final _explanation = RegExp(
    r'^(?:come funziona|cosa significa|cos e|spiegami|che cos e)\b',
  );
  static final _otherAction = RegExp(
    r'^(?:pubblica|pubblicare|invia|inviare|manda|mandare|salva|salvare)\b',
  );

  @override
  TaskInterpretation interpret(String input) {
    final normalized = _normalize(input);
    if (normalized.isEmpty ||
        _explanation.hasMatch(normalized) ||
        _otherAction.hasMatch(normalized)) {
      return const TaskUnresolved();
    }

    // Una negazione separata da virgola o avversativa non deve attivare il
    // task negato: «non fare un post, voglio un reel» → solo reel.
    final clauses = normalized.split(
      RegExp(r'\s*(?:,|\bma\b|\binvece\b|\bpero\b)\s*'),
    );
    final positive = clauses.where(
      (part) =>
          part.isNotEmpty &&
          !RegExp(r'\b(?:non|senza|evita|evitare)\b').hasMatch(part),
    );
    final text = positive.join(' ');
    if (text.isEmpty) return const TaskUnresolved();

    final requested =
        _request.hasMatch(text) ||
        (text != normalized && _request.hasMatch(normalized));
    final brief = _phrases.values
        .expand((phrases) => phrases)
        .any((phrase) => text == phrase || text.startsWith('$phrase per '));
    // Grafica e post su un argomento vengono prima dei testi del Team:
    // «la grafica del post» è una grafica, non una didascalia.
    if (requested && _isTopicPost(text)) return const TopicPostMatch();
    if ((requested || _graphicFirst.hasMatch(text)) && _graphic.hasMatch(text)) {
      return const GraphicMatch();
    }
    if (!requested && !brief) return const TaskUnresolved();

    final matches = [
      for (final kind in CrewTaskKind.values)
        if (_phrases[kind]!.any(
          (phrase) => _hasPhrase(
            kind == CrewTaskKind.socialPost
                ? text.replaceAll('post visita', '')
                : text,
            phrase,
          ),
        ))
          kind,
    ];
    if (matches.isEmpty && _genericVisit.hasMatch(text)) {
      return const TaskChoices(_visitChoices);
    }
    if (matches.isEmpty) return const TaskUnresolved();
    final slots = TaskSlots(clientName: _clientName(input));
    if (matches.length > 1) return TaskChoices(matches, slots: slots);
    return TaskMatch(matches.single, slots: slots);
  }

  /// Oggetti di una grafica dell'immobile (Studio).
  static final _graphic = RegExp(
    r'\b(?:grafica|grafiche|locandina|volantino|cartello|immagine)\b',
  );

  /// «Grafica del trilocale» detto senza verbo è già una richiesta.
  static final _graphicFirst = RegExp(
    r'^(?:la |una )?(?:grafica|locandina|volantino|cartello)\b',
  );

  /// Indizi di un post su un argomento (non su un immobile).
  static final _topicMarker = RegExp(
    r'\b(?:consigli|consiglio|curiosita|suggerimenti|informativo|educativo|'
    r'mutuo|mutui|mercato immobiliare|tasse|detrazioni|bonus casa)\b',
  );

  /// «Post su …» / «contenuto sul …»: l'argomento è la parola che segue.
  static final _postOn = RegExp(
    r'\b(?:post|contenuto)\s+(?:su|sul|sullo|sulla|sui|sugli|sulle|'
    r'riguardo|che parli di)\s+(?:un |una |il |la |lo |l )?(\w+)',
  );

  /// Dopo «post su …» queste parole indicano un immobile, non un argomento.
  static const _propertyWords = {
    'immobile', 'immobili', 'casa', 'trilocale', 'bilocale', 'monolocale',
    'quadrilocale', 'appartamento', 'villa', 'villetta', 'attico',
    'mansarda', 'loft', 'annuncio', 'questo', 'questa',
  };

  static bool _isTopicPost(String text) {
    if (_topicMarker.hasMatch(text)) return true;
    final subject = _postOn.firstMatch(text)?.group(1);
    return subject != null && !_propertyWords.contains(subject);
  }

  static bool _hasPhrase(String text, String phrase) =>
      RegExp('(?:^|\\s)${RegExp.escape(phrase)}(?=\\s|\$)').hasMatch(text);

  static String _normalize(String input) => input
      .toLowerCase()
      .replaceAll(RegExp(r'[àáâä]'), 'a')
      .replaceAll(RegExp(r'[èéêë]'), 'e')
      .replaceAll(RegExp(r'[ìíîï]'), 'i')
      .replaceAll(RegExp(r'[òóôö]'), 'o')
      .replaceAll(RegExp(r'[ùúûü]'), 'u')
      .replaceAll(RegExp(r'[^a-z0-9\s,]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  /// Il nome dopo «rispondi a / scrivi a / messaggio per …».
  ///
  /// Il verbo si cerca senza badare alle maiuscole, il nome no: deve iniziare
  /// con la maiuscola come l'ha scritto l'utente, altrimenti non è un nome
  /// («rispondi a chi chiede il prezzo»). Mai un nome inventato.
  static String? _clientName(String input) {
    final match = _clientIntro.firstMatch(input);
    final name = match?.group(1);
    if (name == null) return null;
    final first = name[0];
    if (first != first.toUpperCase() || first == first.toLowerCase()) {
      return null;
    }
    if (_notNames.contains(name.toLowerCase())) return null;
    return name;
  }

  static final _clientIntro = RegExp(
    r'\b(?:[Rr]ispondi|[Rr]ispondo|[Ss]crivi|[Ss]crivimi|[Mm]essaggio)\s+'
    r'(?:a|ad|per)\s+([A-Za-zÀ-ÿ][a-zà-ÿ]+)\b',
  );

  /// Parole con la maiuscola che seguono «scrivi per …» ma non sono clienti.
  static const _notNames = {
    'instagram', 'facebook', 'linkedin', 'tiktok', 'whatsapp', 'immobiliare',
    'idealista', 'casa', 'lui', 'lei', 'loro', 'chi', 'tutti', 'me', 'te',
  };
}
