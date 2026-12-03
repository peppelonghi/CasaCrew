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

/// Resume work on a saved draft.
class RecentDraftResumeRequested extends RecentIntent {
  final Draft draft;

  const RecentDraftResumeRequested(this.draft);
}

/// Open the full Drafts tab.
class RecentShowAllDraftsRequested extends RecentIntent {
  const RecentShowAllDraftsRequested();
}

