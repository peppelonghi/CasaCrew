import 'crew_member.dart';

/// Catalogo delle attività: quali esistono, di quale ruolo sono e se serve
/// il nome del cliente.
///
/// Esiste prima dei dati: la card del tab Team lo usa per mostrare le
/// attività ([of]); la schermata Attività lo riceve negli argomenti e, solo
/// quando l'utente preme "Prepara il testo", lo trasforma in un [CrewTask]
/// con [CrewTask.of]. È anche la chiave del Registry dei generator
/// (`CrewTaskRunnerImpl` nel modulo casacrew_assistant).
///
/// [socialPost] è la didascalia del post di un immobile: non è un'attività
/// del Team ([inTeam] falso, quindi [of] non la mostra). La scrivono lo
/// Studio («Crea con l'AI» nel dettaglio bozza) e Platinotto («Grafica
/// immobile»), con lo stesso motore delle attività.
enum CrewTaskKind {
  listing(CrewRole.marketing),
  socialPost(CrewRole.marketing, inTeam: false),
  reelScript(CrewRole.marketing),
  firstReply(CrewRole.clients, needsClient: true),
  afterVisit(CrewRole.clients, needsClient: true),
  priceRequest(CrewRole.clients, needsClient: true),
  visitSheet(CrewRole.visits),
  pitch(CrewRole.visits),
  buyerQuestions(CrewRole.visits, needsClient: true);

  const CrewTaskKind(
    this.role, {
    this.needsClient = false,
    this.inTeam = true,
  });

  final CrewRole role;

  /// Serve il nome del cliente: il comando è un [ClientTask].
  final bool needsClient;

  /// È un'attività del Team (tab Team, schermata Attività, chip di
  /// Platinotto). Falso solo per [socialPost].
  final bool inTeam;

  /// Le attività del Team di [role], nell'ordine in cui si mostrano.
  static List<CrewTaskKind> of(CrewRole role) => values
      .where((kind) => kind.role == role && kind.inTeam)
      .toList(growable: false);
}
