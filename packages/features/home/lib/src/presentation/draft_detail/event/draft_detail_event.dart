import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

sealed class DraftDetailIntent extends UiIntent {
  const DraftDetailIntent();
}

class InitDraftDetail extends DraftDetailIntent {
  final Draft draft;

  const InitDraftDetail(this.draft);
}

class DraftDetailChannelToggled extends DraftDetailIntent {
  final DraftChannel channel;

  const DraftDetailChannelToggled(this.channel);
}

class DraftDetailPlacementChanged extends DraftDetailIntent {
  final SocialPublishType placement;

  const DraftDetailPlacementChanged(this.placement);
}

class DraftDetailCaptionChanged extends DraftDetailIntent {
  final String caption;

  const DraftDetailCaptionChanged(this.caption);
}

class DraftDetailDownloadRequested extends DraftDetailIntent {
  const DraftDetailDownloadRequested();
}

class DraftDetailSaveRequested extends DraftDetailIntent {
  const DraftDetailSaveRequested();
}

class DraftDetailDeleteConfirmationRequested extends DraftDetailIntent {
  const DraftDetailDeleteConfirmationRequested();
}

class DraftDetailDeleteRequested extends DraftDetailIntent {
  const DraftDetailDeleteRequested();
}

class DraftDetailEditGraphicRequested extends DraftDetailIntent {
  const DraftDetailEditGraphicRequested();
}

class DraftDetailBackRequested extends DraftDetailIntent {
  const DraftDetailBackRequested();
}

/// «Crea con l'AI» sulla didascalia: il ViewModel prepara il dialog.
class DraftDetailWriteCaptionOpened extends DraftDetailIntent {
  const DraftDetailWriteCaptionOpened();
}

/// Dal dialog: scrivi la didascalia con [tone].
class DraftDetailWriteCaptionRequested extends DraftDetailIntent {
  final Character tone;
  const DraftDetailWriteCaptionRequested(this.tone);
}

sealed class DraftDetailEffect implements UiEffect {
  const DraftDetailEffect();
}

class ConfirmDeleteDraftDetailEffect extends DraftDetailEffect {
  const ConfirmDeleteDraftDetailEffect();
}

/// Apre il dialog «Crea con l'AI» (solo il tono). [replacesCaption]: c'è già
/// una didascalia e verrà sostituita.
class ShowWriteCaptionEffect extends DraftDetailEffect {
  final Character tone;
  final bool replacesCaption;
  const ShowWriteCaptionEffect({required this.tone, required this.replacesCaption});
}
