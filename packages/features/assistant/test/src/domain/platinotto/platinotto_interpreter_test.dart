import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_assistant/src/domain/domain.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class RuleBasedPlatinottoInterpreterTest extends BaseTest {
  static const interpreter = RuleBasedPlatinottoInterpreter();

  @override
  void tests() {
    final examples = <CrewTaskKind, List<String>>{
      CrewTaskKind.listing: [
        'Scrivimi un annuncio immobiliare',
        'Prepara la descrizione della casa',
        'Mi serve un testo per l’annuncio',
        'Fammi una scheda annuncio',
      ],
      CrewTaskKind.socialPost: [
        'Scrivi un post Instagram',
        'Fammi un contenuto social',
        'Vorrei una didascalia del post',
        'Prepara il testo per Facebook',
      ],
      CrewTaskKind.reelScript: [
        'Preparami un reel',
        'Scrivimi un copione video',
        'Mi serve lo script per un reel',
        'Voglio un video breve',
      ],
      CrewTaskKind.firstReply: [
        'Scrivi la prima risposta al cliente',
        'Prepara un primo messaggio al cliente',
        'Mi serve una risposta a un nuovo contatto',
        'Fammi una risposta iniziale',
      ],
      CrewTaskKind.afterVisit: [
        'Scrivi un messaggio dopo la visita',
        'Prepara un follow up visita',
        'Mi serve un ringraziamento per la visita',
        'Voglio una risposta dopo la visita',
      ],
      CrewTaskKind.priceRequest: [
        'Rispondi a Marco che chiede il prezzo',
        'Prepara una risposta sul prezzo',
        'Mi serve una risposta alla richiesta di prezzo',
        'Scrivimi cosa rispondere al cliente che chiede quanto costa',
      ],
      CrewTaskKind.visitSheet: [
        'Prepara una scheda visita',
        'Mi serve una checklist per la visita',
        'Fammi un promemoria per la visita',
        'Scrivi una scheda da usare durante la visita',
      ],
      CrewTaskKind.pitch: [
        'Prepara una presentazione dell’immobile',
        'Mi serve un discorso per la visita',
        'Come presento la casa durante la visita?',
        'Fammi un pitch di visita',
      ],
      CrewTaskKind.buyerQuestions: [
        'Prepara delle domande per l’acquirente',
        'Mi servono domande da fare al cliente',
        'Fammi domande per capire cosa cerca',
        'Scrivi le domande per chi visita',
      ],
    };

    test('il catalogo copre tutti i task del Team', () {
      expect(examples.keys.toSet(), CrewTaskKind.values.toSet());
    });

    for (final entry in examples.entries) {
      for (final phrase in entry.value) {
        test('${entry.key.name}: $phrase', () {
          expect(
            interpreter.interpret(phrase),
            isA<TaskMatch>().having((match) => match.kind, 'kind', entry.key),
          );
        });
      }
    }

    test('richiesta generica per visita mostra le attività pertinenti', () {
      expect(
        interpreter.interpret('Prepara un contenuto per la visita'),
        const TaskChoices([
          CrewTaskKind.visitSheet,
          CrewTaskKind.pitch,
          CrewTaskKind.buyerQuestions,
        ]),
      );
    });

    test(
      'due attività esplicite restano scelte, senza priorità arbitraria',
      () {
        expect(
          interpreter.interpret('Fammi un post e uno script reel'),
          const TaskChoices([CrewTaskKind.socialPost, CrewTaskKind.reelScript]),
        );
      },
    );

    test('nega il post e sceglie il reel', () {
      expect(
        interpreter.interpret('Non fare un post, voglio un reel'),
        const TaskMatch(CrewTaskKind.reelScript),
      );
      expect(
        interpreter.interpret('Non voglio un post ma un reel'),
        const TaskMatch(CrewTaskKind.reelScript),
      );
    });

    test('post visita è un follow up, non un post social', () {
      expect(
        interpreter.interpret('Scrivi un messaggio post visita'),
        const TaskMatch(CrewTaskKind.afterVisit),
      );
    });

    test('un post per la visita resta un post social', () {
      expect(
        interpreter.interpret('Prepara un contenuto social per la visita'),
        const TaskMatch(CrewTaskKind.socialPost),
      );
    });

    test('una domanda sul post non ordina di crearlo', () {
      expect(
        interpreter.interpret('Come funziona un post social?'),
        const TaskUnresolved(),
      );
    });

    test('pubblicare non equivale a preparare', () {
      expect(
        interpreter.interpret('Pubblica un post su Instagram'),
        const TaskUnresolved(),
      );
    });

    test('una richiesta fuori catalogo usa il fallback', () {
      expect(
        interpreter.interpret('Fissa un appuntamento domani'),
        const TaskUnresolved(),
      );
    });

    test('frase generica senza oggetto usa il fallback', () {
      expect(
        interpreter.interpret('Fammi qualcosa per questa casa'),
        const TaskUnresolved(),
      );
    });

    test('estrae solo il nome detto nella richiesta', () {
      expect(
        interpreter.interpret('Rispondi a Marco che chiede il prezzo'),
        const TaskMatch(
          CrewTaskKind.priceRequest,
          slots: TaskSlots(clientName: 'Marco'),
        ),
      );
    });

    test('il nome si prende anche in minuscolo e diventa maiuscolo', () {
      expect(
        interpreter.interpret('rispondi a marco che chiede il prezzo'),
        const TaskMatch(
          CrewTaskKind.priceRequest,
          slots: TaskSlots(clientName: 'Marco'),
        ),
      );
    });

    test('«chi» dopo «rispondi a» non è un nome', () {
      expect(
        interpreter.interpret('rispondi a chi chiede il prezzo'),
        const TaskMatch(CrewTaskKind.priceRequest),
      );
    });

    test('un social con la maiuscola non è un cliente', () {
      final result = interpreter.interpret('Scrivi per Instagram un post');
      expect(result, const TaskMatch(CrewTaskKind.socialPost));
    });

    group('grafica', () {
      for (final phrase in [
        'Fammi la grafica del trilocale',
        'Prepara una locandina per la villa',
        'grafica del bilocale',
        'Crea la grafica del post',
      ]) {
        test(phrase, () {
          expect(interpreter.interpret(phrase), const GraphicMatch());
        });
      }
    });

    group('post su un argomento', () {
      for (final phrase in [
        'Scrivimi un post con consigli per chi vende casa',
        'Fammi un post sul mutuo',
        'Prepara un contenuto sulle detrazioni',
        'Scrivi un post di curiosità sul mercato immobiliare',
        'Fammi un post sugli errori da evitare',
      ]) {
        test(phrase, () {
          expect(interpreter.interpret(phrase), const TopicPostMatch());
        });
      }
    });

    test('un post sul trilocale resta il post dell\'immobile', () {
      expect(
        interpreter.interpret('Scrivi un post sul trilocale'),
        const TaskMatch(CrewTaskKind.socialPost),
      );
    });

    group('saluti e domande sull\'app', () {
      for (final (phrase, topic) in [
        ('Ciao Platinotto', HelpTopic.greeting),
        ('ciao, platinotto!', HelpTopic.greeting),
        ('buongiorno', HelpTopic.greeting),
        ('grazie mille', HelpTopic.thanks),
        ('Chi sei?', HelpTopic.about),
        ('cosa sai fare', HelpTopic.about),
        ('Come funziona il Team?', HelpTopic.team),
        ('a cosa serve la squadra', HelpTopic.team),
        ('A cosa serve lo Studio?', HelpTopic.studio),
        ('Come funziona il post?', HelpTopic.post),
        ('come funzionano le bozze', HelpTopic.drafts),
        ('come funziona?', HelpTopic.about),
      ]) {
        test(phrase, () {
          expect(interpreter.interpret(phrase), HelpMatch(topic));
        });
      }

      test('un saluto con una richiesta resta la richiesta', () {
        expect(
          interpreter.interpret('Ciao, scrivimi un post per il trilocale'),
          const TaskMatch(CrewTaskKind.socialPost),
        );
      });

      test('«aiutami a» è una richiesta, non una domanda', () {
        expect(
          interpreter.interpret('aiutami a preparare un annuncio'),
          const TaskMatch(CrewTaskKind.listing),
        );
      });
    });

    test('nomi dei task detti da soli sono comandi brevi', () {
      expect(
        interpreter.interpret('Post social'),
        const TaskMatch(CrewTaskKind.socialPost),
      );
      expect(
        interpreter.interpret('Scheda visita'),
        const TaskMatch(CrewTaskKind.visitSheet),
      );
    });
  }
}

void main() => RuleBasedPlatinottoInterpreterTest().run();
