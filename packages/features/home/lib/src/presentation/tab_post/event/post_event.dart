import 'dart:async';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';

import '../../studio_shared/signature_edit.dart';
import '../uimodel/post_state.dart';

sealed class PostIntent extends UiIntent {
  const PostIntent();
}

class InitPost extends PostIntent {
  final Draft? draft;
  const InitPost({this.draft});
}

class PostDraftIdsSynced extends PostIntent {
  final Set<String> existingIds;
  const PostDraftIdsSynced(this.existingIds);
}

class PostSignatureSynced extends PostIntent {
  final DraftSignature? signature;
  const PostSignatureSynced(this.signature);
}

class PostRefreshRequested extends PostIntent {
  final Completer<void>? completer;
  const PostRefreshRequested({this.completer});
}

class PostSectionChanged extends PostIntent {
  final PostSection section;
  const PostSectionChanged(this.section);
}

class PostTopicChanged extends PostIntent {
  final DraftTopic? topic;
  final String? title;
  final String? body;
  const PostTopicChanged({this.topic, this.title, this.body});
}

class PostCoverPhotoSelected extends PostIntent {
  final String path;
  const PostCoverPhotoSelected(this.path);
}

/// "Rimuovi foto del contenuto": il post resta senza foto.
class PostCoverPhotoRemoved extends PostIntent {
  const PostCoverPhotoRemoved();
}

class PostDemoDataRequested extends PostIntent {
  const PostDemoDataRequested();
}

class PostTemplateSelected extends PostIntent {
  final String templateId;
  const PostTemplateSelected(this.templateId);
}

/// Formato e inquadratura, dall'anteprima.
class PostLayoutChanged extends PostIntent {
  final GraphicFormat? format;
  final double? cropX;
  final double? cropY;
  const PostLayoutChanged({this.format, this.cropX, this.cropY});
}

class PostSignatureChanged extends PostIntent {
  final SignatureEdit edit;
  const PostSignatureChanged(this.edit);
}

/// "Usa logo RE/MAX Platinum": logo chiaro su sfondo scuro.
class PostPlatinumLogoRequested extends PostIntent {
  const PostPlatinumLogoRequested();
}

class PostPortraitRemoved extends PostIntent {
  const PostPortraitRemoved();
}

class PostPortraitRestored extends PostIntent {
  const PostPortraitRestored();
}

class PostLogoRemoved extends PostIntent {
  const PostLogoRemoved();
}

class PostLogoRestored extends PostIntent {
  const PostLogoRestored();
}

class PostCreateSignatureRequested extends PostIntent {
  const PostCreateSignatureRequested();
}

class PostPortraitPositionReset extends PostIntent {
  const PostPortraitPositionReset();
}

class PostPrepareSocialPostRequested extends PostIntent {
  final String caption;
  final GraphicCopy? copy;

  const PostPrepareSocialPostRequested({
    this.caption = '',
    this.copy,
  });
}

class PostExportRequested extends PostIntent {
  final GraphicExportFormat format;
  final GraphicCopy? copy;
  const PostExportRequested({required this.format, this.copy});
}

class PostCopyPostDataRequested extends PostIntent {
  const PostCopyPostDataRequested();
}

class PostSaveDraftRequested extends PostIntent {
  final String caption;
  final Set<DraftChannel> channels;
  final SocialPublishType? placement;
  final GraphicCopy? copy;

  const PostSaveDraftRequested({
    required this.caption,
    this.channels = const {},
    this.placement,
    this.copy,
  });
}

class PostOpenDraftsRequested extends PostIntent {
  const PostOpenDraftsRequested();
}

/// Da Bozze: aprire una bozza ([draft]) o iniziare un nuovo post (null).
class PostOpenRequested extends PostIntent {
  final Draft? draft;
  const PostOpenRequested(this.draft);
}

/// L'utente ha confermato di sostituire il lavoro corrente.
class PostOpenConfirmed extends PostIntent {
  final Draft? draft;
  const PostOpenConfirmed(this.draft);
}

/// «Crea con l'AI»: il ViewModel prepara il dialog (tono di partenza).
class PostWriteWithAiOpened extends PostIntent {
  const PostWriteWithAiOpened();
}

/// Dal dialog: scrivi titolo, testo e didascalia su [brief] con [tone],
/// per l'argomento selezionato nell'editor.
class PostWriteWithAiRequested extends PostIntent {
  final String brief;
  final Character tone;
  const PostWriteWithAiRequested(this.brief, this.tone);
}

sealed class PostEffect implements UiEffect {
  const PostEffect();
}

class CopyPostCaptionEffect extends PostEffect {
  const CopyPostCaptionEffect();
}

/// Chiede conferma prima di sostituire il lavoro corrente con [draft]
/// (o con un nuovo post se null).
class ConfirmReplacePostEffect extends PostEffect {
  final Draft? draft;
  const ConfirmReplacePostEffect(this.draft);
}

/// Apre il dialog «Crea con l'AI». [replacesTexts]: titolo, testo o
/// didascalia ci sono già e verranno sostituiti.
class ShowWriteWithAiEffect extends PostEffect {
  final Character tone;
  final bool replacesTexts;
  const ShowWriteWithAiEffect({required this.tone, required this.replacesTexts});
}
