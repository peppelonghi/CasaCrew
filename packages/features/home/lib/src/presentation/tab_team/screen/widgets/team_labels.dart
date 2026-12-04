import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';

/// Le etichette tradotte di ruoli, caratteri e attività per il tab Team.
/// Le stesse esistono in crew (`CrewLabels`): le due feature non si
/// importano.
extension TeamLabels on HomeLocalizations {
  String teamRole(CrewRole role) => switch (role) {
    CrewRole.marketing => teamRoleMarketing,
    CrewRole.clients => teamRoleClients,
    CrewRole.visits => teamRoleVisits,
  };

  String teamCharacter(Character character) => switch (character) {
    Character.precise => teamCharacterPrecise,
    Character.empathetic => teamCharacterEmpathetic,
    Character.brilliant => teamCharacterBrilliant,
  };

  String teamTask(CrewTaskKind kind) => switch (kind) {
    CrewTaskKind.listing => teamTaskListing,
    CrewTaskKind.socialPost => teamTaskSocialPost,
    CrewTaskKind.reelScript => teamTaskReelScript,
    CrewTaskKind.firstReply => teamTaskFirstReply,
    CrewTaskKind.afterVisit => teamTaskAfterVisit,
    CrewTaskKind.priceRequest => teamTaskPriceRequest,
    CrewTaskKind.visitSheet => teamTaskVisitSheet,
    CrewTaskKind.pitch => teamTaskPitch,
    CrewTaskKind.buyerQuestions => teamTaskBuyerQuestions,
  };
}

/// Le iniziali di un nome, al massimo due lettere.
String teamInitials(String name) {
  final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
  if (words.isEmpty) return '?';
  if (words.length == 1) {
    final w = words.first;
    return w.substring(0, w.length < 2 ? w.length : 2).toUpperCase();
  }
  return words.take(2).map((w) => w[0]).join().toUpperCase();
}
