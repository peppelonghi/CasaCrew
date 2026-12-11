// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'assistant_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AssistantLocalizationsIt extends AssistantLocalizations {
  AssistantLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get crewTitle => 'La tua squadra';

  @override
  String get crewLoadError => 'Non riesco a caricare la squadra.';

  @override
  String crewEditMember(String name) {
    return 'Modifica $name';
  }

  @override
  String get crewRoleMarketing => 'Marketing';

  @override
  String get crewRoleClients => 'Assistente clienti';

  @override
  String get crewRoleVisits => 'Assistente visite';

  @override
  String get crewCharacterPrecise => 'Preciso';

  @override
  String get crewCharacterEmpathetic => 'Empatico';

  @override
  String get crewCharacterBrilliant => 'Brillante';

  @override
  String get crewTaskListing => 'Annuncio immobiliare';

  @override
  String get crewTaskSocialPost => 'Didascalia del post';

  @override
  String get crewTaskReelScript => 'Copione reel';

  @override
  String get crewTaskFirstReply => 'Prima risposta';

  @override
  String get crewTaskAfterVisit => 'Dopo la visita';

  @override
  String get crewTaskPriceRequest => 'Richiesta sul prezzo';

  @override
  String get crewTaskVisitSheet => 'Scheda visita';

  @override
  String get crewTaskPitch => 'Presentazione in 60 secondi';

  @override
  String get crewTaskBuyerQuestions => 'Domande per l’acquirente';

  @override
  String crewTaskWith(String name, String role) {
    return 'Con $name · $role';
  }

  @override
  String get crewTaskProperty => 'Immobile';

  @override
  String get crewTaskNoProperties =>
      'Non hai ancora immobili. Aggiungine uno nello Studio e torna qui.';

  @override
  String get crewTaskPropertiesError =>
      'Non riesco a caricare i tuoi immobili.';

  @override
  String get crewTaskClientName => 'Nome del cliente';

  @override
  String get crewTaskClientHint => 'Es. Sig.ra Russo';

  @override
  String get crewTaskClientMissing => 'Scrivi il nome del cliente';

  @override
  String crewTaskTone(String name) {
    return 'Tono · parte dal carattere di $name';
  }

  @override
  String get crewTaskGenerate => 'Prepara il testo';

  @override
  String get crewTaskRegenerate => 'Rigenera';

  @override
  String get crewTaskCopy => 'Copia';

  @override
  String get crewTaskCopied => 'Testo copiato';

  @override
  String get crewTaskText => 'Testo';

  @override
  String crewTaskFromTemplate(String tone) {
    return 'Da modello · tono $tone';
  }

  @override
  String crewTaskFromAi(String tone) {
    return 'AI · tono $tone';
  }

  @override
  String get crewTaskEditable => 'Puoi modificarlo qui';

  @override
  String get crewTaskError => 'Non sono riuscito a preparare il testo.';

  @override
  String get crewMemberName => 'Nome';

  @override
  String get crewMemberCharacter => 'Carattere';

  @override
  String crewMemberCharacterHint(String name) {
    return 'Decide il tono di partenza dei testi che prepari con $name. Puoi sempre cambiarlo sul singolo testo.';
  }

  @override
  String get crewMemberSave => 'Salva';

  @override
  String get crewMemberSaved => 'Modifiche salvate';

  @override
  String get crewMemberNameMissing => 'Il nome non può essere vuoto';

  @override
  String get crewMemberSaveError => 'Non sono riuscito a salvare le modifiche.';

  @override
  String get crewBack => 'Indietro';

  @override
  String get crewTaskSource => 'Chi scrive il testo';

  @override
  String get crewTaskSourceTemplate => 'Modello';

  @override
  String get crewTaskSourceAi => 'AI';

  @override
  String get crewTaskSourceTemplateHint =>
      'Testo immediato e gratuito, sempre uguale a parità di dati.';

  @override
  String get crewTaskSourceAiHint =>
      'Lo scrive l’AI con il tono scelto: ci vuole qualche secondo.';

  @override
  String get crewTaskAiFallback =>
      'L’AI non ha risposto: questo testo è da modello. Puoi riprovare con Rigenera.';

  @override
  String get platinottoTitle => 'Platinotto';

  @override
  String get platinottoInputHint => 'Chiedimi cosa vuoi preparare';

  @override
  String get platinottoSend => 'Invia';

  @override
  String get platinottoBusy => 'Sto preparando la risposta…';

  @override
  String get platinottoChooseTask => 'Quale attività vuoi preparare?';

  @override
  String get platinottoChooseProperty => 'A quale immobile ti riferisci?';

  @override
  String get platinottoNoProperty => 'Crea prima un immobile nello Studio.';

  @override
  String get platinottoAskClient => 'Come si chiama il cliente?';

  @override
  String platinottoRecognized(String task) {
    return 'Attività riconosciuta: $task';
  }

  @override
  String get platinottoError => 'Qualcosa non è andato. Riprova.';

  @override
  String get platinottoRegenerate => 'Rigenera';

  @override
  String get platinottoCopy => 'Copia';

  @override
  String get platinottoRestart => 'Ricomincia';

  @override
  String get platinottoCopied => 'Testo copiato';

  @override
  String get platinottoUseAsCaption => 'Usa come didascalia';

  @override
  String get platinottoOpenGraphic => 'Apri in Contenuti social';

  @override
  String get platinottoOpenStudio => 'Apri lo Studio';

  @override
  String get platinottoUseAndOpenStudio => 'Usa e apri lo Studio';

  @override
  String get platinottoReplaceCaptionTitle => 'Sostituire la didascalia?';

  @override
  String get platinottoReplaceCaptionMessage =>
      'La bozza ha già una didascalia: verrà sostituita con questo testo.';

  @override
  String get platinottoCancel => 'Annulla';

  @override
  String get platinottoReplace => 'Sostituisci';

  @override
  String platinottoGraphicReady(String title) {
    return 'Preparo la grafica di «$title» nello Studio.';
  }

  @override
  String platinottoCaptionSaved(String title) {
    return 'Didascalia salvata nella bozza «$title».';
  }

  @override
  String get platinottoAskTopicChange => 'Cosa vuoi cambiare?';

  @override
  String get platinottoTopicChangeHint => 'Es. più breve, tono più formale';

  @override
  String get platinottoGreeting => 'Ciao, come posso aiutarti?';

  @override
  String get platinottoChipGraphic => 'Grafica immobile';

  @override
  String get platinottoChipTopicPost => 'Post su un argomento';

  @override
  String get platinottoShortcutsCreate => 'CREA';

  @override
  String get platinottoAskTopic => 'Di cosa vuoi parlare?';

  @override
  String get platinottoTopicSummary => 'Scegli il tono e preparo il post.';

  @override
  String get platinottoWriteTopicPost => 'Prepara il post';

  @override
  String get platinottoChooseTopic => 'Che tipo di post vuoi preparare?';

  @override
  String get platinottoTopicCuriosita => 'Curiosità';

  @override
  String get platinottoTopicConsigliVendita => 'Consigli per vendere';

  @override
  String get platinottoTopicConsigliAcquisto => 'Consigli per acquistare';

  @override
  String get platinottoTopicHint => 'Es. tre errori da evitare quando vendi';

  @override
  String get platinottoHelpGreeting =>
      'Ciao! Posso scrivere i testi del Team, aprire la grafica di un immobile o preparare un post su un argomento. Cosa ti serve?';

  @override
  String get platinottoHelpThanks =>
      'Figurati! Se ti serve altro, chiedi pure.';

  @override
  String get platinottoHelpAbout =>
      'Sono Platinotto. Dimmi cosa vuoi preparare: un annuncio, un post, una risposta a un cliente, la grafica di un immobile… Oppure tocca una delle scelte qui sotto.';

  @override
  String get platinottoHelpTeam =>
      'Il Team sono Mia (marketing), Leo (clienti) e Nico (visite). Scegli un\'attività, l\'immobile e il tono: il testo lo scrive il modello o l\'AI, poi puoi copiarlo o modificarlo.';

  @override
  String get platinottoHelpStudio =>
      'Nello Studio crei la grafica di un immobile: importi l\'annuncio o carichi una foto, scegli template e firma, poi la scarichi o la salvi come bozza.';

  @override
  String get platinottoHelpPost =>
      'In Post crei una grafica su un argomento, come consigli o curiosità: scrivi titolo e testo, scegli la foto e salvi la bozza.';

  @override
  String get platinottoHelpDrafts =>
      'In Bozze ritrovi grafiche e post salvati: puoi modificarli, scegliere i canali e preparare la pubblicazione.';

  @override
  String get platinottoHelpNotUnderstood =>
      'Non ho capito cosa preparare. Scegli qui sotto o riprova con altre parole, per esempio «fammi un annuncio per il trilocale».';

  @override
  String get platinottoGenerate => 'Prepara il testo';

  @override
  String get platinottoTone => 'Tono';

  @override
  String get platinottoSource => 'Chi scrive il testo';

  @override
  String get platinottoSourceTemplate => 'Modello';

  @override
  String get platinottoSourceAi => 'AI';

  @override
  String platinottoClient(String name) {
    return 'Cliente: $name';
  }
}
