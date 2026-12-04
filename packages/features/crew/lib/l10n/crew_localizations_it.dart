// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'crew_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class CrewLocalizationsIt extends CrewLocalizations {
  CrewLocalizationsIt([String locale = 'it']) : super(locale);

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
  String get crewTaskSocialPost => 'Post social';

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
      'Lo scrive l’AI con il tono scelto: ci vuole qualche secondo e consuma il budget AI.';

  @override
  String get crewTaskAiFallback =>
      'L’AI non ha risposto: questo testo è da modello. Puoi riprovare con Rigenera.';
}
