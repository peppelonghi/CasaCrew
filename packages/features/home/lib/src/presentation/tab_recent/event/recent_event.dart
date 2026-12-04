import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

sealed class RecentIntent extends UiIntent {
  const RecentIntent();
}

class InitRecent extends RecentIntent {
  const InitRecent();
}

/// Sync pending edits and fetch changes made elsewhere.
class RecentRefreshRequested extends RecentIntent {
  const RecentRefreshRequested();
}

/// Start a new graphic or social post in an empty editor.
class RecentNewWorkRequested extends RecentIntent {
  final DraftKind kind;

  const RecentNewWorkRequested({this.kind = DraftKind.property});
}

/// Start a new team activity from the "Cosa creiamo?" chooser.
class RecentNewTeamActivityRequested extends RecentIntent {
  const RecentNewTeamActivityRequested();
}

/// Resume work on a saved draft.
class RecentDraftResumeRequested extends RecentIntent {
  final Draft draft;

  const RecentDraftResumeRequested(this.draft);
}

/// Open the full Drafts tab.
class RecentShowAllDraftsRequested extends RecentIntent {
  const RecentShowAllDraftsRequested();
}

/// Retry loading the recent works section.
class RecentWorksRetryRequested extends RecentIntent {
  const RecentWorksRetryRequested();
}

/// Connect Google Calendar from the agenda card.
class RecentAgendaConnectRequested extends RecentIntent {
  const RecentAgendaConnectRequested();
}

/// Open the full agenda view.
class RecentAgendaOpenRequested extends RecentIntent {
  const RecentAgendaOpenRequested();
}

/// Retry loading the agenda section.
class RecentAgendaRetryRequested extends RecentIntent {
  const RecentAgendaRetryRequested();
}

/// Navigate to the Team tab.
class RecentManageTeamRequested extends RecentIntent {
  const RecentManageTeamRequested();
}

/// Open a specific agent in the Team tab.
class RecentAgentSelected extends RecentIntent {
  final String agentId;

  const RecentAgentSelected(this.agentId);
}

/// Retry loading the team agents section.
class RecentTeamRetryRequested extends RecentIntent {
  const RecentTeamRetryRequested();
}

/// Open a team material item.
class RecentMaterialSelected extends RecentIntent {
  final String materialId;

  const RecentMaterialSelected(this.materialId);
}

/// Open all team materials.
class RecentShowAllMaterialsRequested extends RecentIntent {
  const RecentShowAllMaterialsRequested();
}

/// Open Guides & Lab.
class RecentGuideRequested extends RecentIntent {
  const RecentGuideRequested();
}
