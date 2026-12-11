import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

/// Le etichette tradotte di ruoli, caratteri e attività per le schermate di
/// crew. Gemelle di `TeamLabels` nella home.
extension CrewLabels on AssistantLocalizations {
  String role(CrewRole role) => switch (role) {
    CrewRole.marketing => crewRoleMarketing,
    CrewRole.clients => crewRoleClients,
    CrewRole.visits => crewRoleVisits,
  };

  String character(Character character) => switch (character) {
    Character.precise => crewCharacterPrecise,
    Character.empathetic => crewCharacterEmpathetic,
    Character.brilliant => crewCharacterBrilliant,
  };

  String task(CrewTaskKind kind) => switch (kind) {
    CrewTaskKind.listing => crewTaskListing,
    CrewTaskKind.socialPost => crewTaskSocialPost,
    CrewTaskKind.reelScript => crewTaskReelScript,
    CrewTaskKind.firstReply => crewTaskFirstReply,
    CrewTaskKind.afterVisit => crewTaskAfterVisit,
    CrewTaskKind.priceRequest => crewTaskPriceRequest,
    CrewTaskKind.visitSheet => crewTaskVisitSheet,
    CrewTaskKind.pitch => crewTaskPitch,
    CrewTaskKind.buyerQuestions => crewTaskBuyerQuestions,
  };
}

/// Le iniziali di un nome, al massimo due lettere.
String crewInitials(String name) {
  final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
  if (words.isEmpty) return '?';
  if (words.length == 1) {
    final w = words.first;
    return w.substring(0, w.length < 2 ? w.length : 2).toUpperCase();
  }
  return words.take(2).map((w) => w[0]).join().toUpperCase();
}
