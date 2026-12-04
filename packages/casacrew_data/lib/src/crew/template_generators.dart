import 'package:casacrew_domain/casacrew_domain.dart';

import 'crew_voice.dart';
import 'property_facts.dart';
import 'template_task_generator.dart';

// Marketing

/// Annuncio immobiliare: slogan dal tono, titolo con luogo e dati, prezzo
/// (o canone, se è un affitto).
class ListingTemplateGenerator extends TemplateTaskGenerator<ListingTask> {
  const ListingTemplateGenerator();

  @override
  String compose(ListingTask task, PropertyFacts p, CrewVoice voice) => [
    voice.tagline(p),
    '${p.title}${p.place}${p.facts.isEmpty ? '' : ': ${p.facts}'}.',
    if (p.hasPrice) '${p.isRent ? 'Canone' : 'Prezzo'}: ${p.price}',
  ].join('\n\n');
}

/// Post social da modello: slogan, immobile, invito alla visita, hashtag
/// (città, #casa, #vendita o #affitto).
///
/// Con la scelta "AI" il post lo scrive `AiTaskGenerator`, e questo è il suo
/// ripiego quando l'AI non può rispondere.
class SocialPostTemplateGenerator extends TemplateTaskGenerator<SocialPostTask> {
  const SocialPostTemplateGenerator();

  @override
  String compose(SocialPostTask task, PropertyFacts p, CrewVoice voice) => [
    voice.tagline(p),
    '${p.title}${p.place}.${p.facts.isEmpty ? '' : ' ${p.facts}.'}',
    'Scrivimi per una visita.',
    [p.cityTag, '#casa', p.isRent ? '#affitto' : '#vendita']
        .where((t) => t.isNotEmpty)
        .join(' '),
  ].join('\n\n');
}

/// Copione di un reel di 30 secondi, scena per scena.
class ReelScriptTemplateGenerator extends TemplateTaskGenerator<ReelScriptTask> {
  const ReelScriptTemplateGenerator();

  @override
  String compose(ReelScriptTask task, PropertyFacts p, CrewVoice voice) => [
    'Copione · 30 secondi',
    '0–5 s · La porta si apre sull\'ingresso. Voce: «${voice.tagline(p)}»',
    '5–15 s · Gli ambienti principali${p.facts.isEmpty ? '' : ' (${p.facts})'}.',
    '15–25 s · Il dettaglio più bello della casa, con calma.',
    '25–30 s · «${p.title}${p.place}. Scrivimi per una visita.»',
  ].join('\n');
}

// Clienti

/// Prima risposta a un cliente: conferma che l'immobile è disponibile, con
/// dati e prezzo, e propone una visita.
class FirstReplyTemplateGenerator extends ClientMessageGenerator<FirstReplyTask> {
  const FirstReplyTemplateGenerator();

  @override
  String body(FirstReplyTask task, PropertyFacts p) => [
    'Le confermo che è ancora disponibile: ${p.title}${p.place}'
        '${p.facts.isEmpty ? '' : ', ${p.facts}'}'
        '${p.hasPrice ? ', ${p.price}' : ''}.',
    'Possiamo vederlo insieme nei prossimi giorni: mi dica quando le è più comodo.',
  ].join(' ');
}

/// Messaggio dopo la visita: ringrazia e propone una seconda visita.
class AfterVisitTemplateGenerator extends ClientMessageGenerator<AfterVisitTask> {
  const AfterVisitTemplateGenerator();

  @override
  String body(AfterVisitTask task, PropertyFacts p) =>
      'Grazie per la visita a ${p.title}${p.place}. Se ha domande su spese, '
      'tempi o mutuo, sono qui. Le farebbe piacere fissare una seconda visita?';
}

/// Risposta a una domanda sul prezzo. Senza prezzo nell'immobile propone di
/// parlarne a voce invece di scrivere una cifra vuota.
class PriceRequestTemplateGenerator
    extends ClientMessageGenerator<PriceRequestTask> {
  const PriceRequestTemplateGenerator();

  @override
  String body(PriceRequestTask task, PropertyFacts p) => p.hasPrice
      ? 'Per ${p.title}${p.place} la richiesta è di ${p.price}. La proprietà '
            'valuta proposte motivate: se vuole, ne parliamo di persona e le '
            'porto un confronto con le vendite recenti in zona.'
      : 'Il prezzo di ${p.title}${p.place} glielo comunico volentieri a voce, '
            'insieme a un confronto con le vendite recenti in zona. '
            'Quando possiamo sentirci?';
}

// Visite

/// Scheda per te prima della visita: cosa portare, percorso, cosa verificare.
class VisitSheetTemplateGenerator extends TemplateTaskGenerator<VisitSheetTask> {
  const VisitSheetTemplateGenerator();

  @override
  String compose(VisitSheetTask task, PropertyFacts p, CrewVoice voice) => [
    'Scheda visita · ${p.title}${p.place}',
    if (p.facts.isNotEmpty) p.facts,
    'Prima di uscire\n• Chiavi e codice del portone\n• Planimetria stampata',
    'Percorso\n1. Ingresso e zona giorno\n2. Cucina\n3. Camere e bagni\n'
        '4. Il punto più bello, per ultimo',
    'Da verificare\n• Spese condominiali\n• Stato di impianti e infissi',
  ].join('\n\n');
}

/// Presentazione a voce di un minuto, da dire durante la visita.
class PitchTemplateGenerator extends TemplateTaskGenerator<PitchTask> {
  const PitchTemplateGenerator();

  @override
  String compose(PitchTask task, PropertyFacts p, CrewVoice voice) => [
    voice.tagline(p),
    '${p.title}${p.place}${p.facts.isEmpty ? '' : ': ${p.facts}'}.',
    if (p.hasPrice) 'La richiesta è di ${p.price}.',
    'Prendiamoci qualche minuto nel punto più bello della casa: è lì che si capisce.',
  ].join(' ');
}

/// Domande da fare all'acquirente. È un `ClientTask` (serve il nome) ma non è
/// un messaggio al cliente: per questo estende [TemplateTaskGenerator] e non
/// [ClientMessageGenerator].
class BuyerQuestionsTemplateGenerator
    extends TemplateTaskGenerator<BuyerQuestionsTask> {
  const BuyerQuestionsTemplateGenerator();

  @override
  String compose(BuyerQuestionsTask task, PropertyFacts p, CrewVoice voice) {
    final name = task.clientName.trim();
    return [
      name.isEmpty ? 'Domande per l\'acquirente' : 'Domande per $name',
      '• Per quando cerca casa?\n'
          '• Ha già una pre-delibera del mutuo?\n'
          '• Cosa non può mancare?\n'
          '• Cosa le è piaciuto di più, e cosa meno?\n'
          '• Chi altro deve vedere la casa prima di decidere?',
    ].join('\n\n');
  }
}
