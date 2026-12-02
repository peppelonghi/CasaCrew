import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

import '../uimodel/draft_ui_models.dart';

sealed class DraftIntent extends UiIntent {
  const DraftIntent();
}

class InitDraft extends DraftIntent {
  const InitDraft();
}

class DraftRefreshRequested extends DraftIntent {
  const DraftRefreshRequested();
}

class DraftFilterChanged extends DraftIntent {
  final DraftKindFilter filter;

  const DraftFilterChanged(this.filter);
}

class DraftDeleteConfirmationRequested extends DraftIntent {
  final String id;

  const DraftDeleteConfirmationRequested(this.id);
}

class DraftDeleteRequested extends DraftIntent {
  final String id;

  const DraftDeleteRequested(this.id);
}

class DraftCreateGraphicRequested extends DraftIntent {
  const DraftCreateGraphicRequested();
}

class DraftEditRequested extends DraftIntent {
  final Draft draft;

  const DraftEditRequested(this.draft);
}

sealed class DraftEffect implements UiEffect {
  const DraftEffect();
}

class ConfirmDeleteDraftEffect extends DraftEffect {
  final String id;

  const ConfirmDeleteDraftEffect(this.id);
}
