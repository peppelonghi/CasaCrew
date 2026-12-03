import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../../studio_shared/studio_preview_panel.dart';
import '../../event/post_event.dart';
import '../../uimodel/post_l10n.dart';
import '../../uimodel/post_state.dart';
import '../post_graphic_spec.dart';

/// Anteprima di Contenuti social: il pannello comune con i testi del post.
class PostPreviewSection extends StatelessWidget {
  const PostPreviewSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final PostData data;
  final void Function(PostIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final hasTitle = data.title.trim().isNotEmpty;
    return StudioPreviewPanel(
      spec: postGraphicSpec(data, l10n: l10n),
      format: data.graphicFormat,
      title: hasTitle ? data.title : l10n.studioPreviewEmptyTitle,
      subtitle: hasTitle ? data.body : l10n.studioPreviewEmptyTopicSubtitle,
      hasPhoto: data.coverImageUrl != null,
      cropX: data.cropX,
      cropY: data.cropY,
      canDownload: data.canDownload,
      isExporting: data.isExporting,
      isSavingDraft: data.isSavingDraft,
      onFormatChanged: (f) => onIntent(PostLayoutChanged(format: f)),
      onCropChanged: ({x, y}) => onIntent(PostLayoutChanged(cropX: x, cropY: y)),
      onDemoRequested: () => onIntent(const PostDemoDataRequested()),
      onDownload: (format, copy) =>
          onIntent(PostExportRequested(format: format, copy: copy)),
      onPreparePost: (copy) => onIntent(
        PostPrepareSocialPostRequested(
          caption: data.socialCaption(l10n),
          copy: copy,
        ),
      ),
      onSaveDraft: (copy) => onIntent(
        PostSaveDraftRequested(caption: data.socialCaption(l10n), copy: copy),
      ),
      onOpenDrafts: () => onIntent(const PostOpenDraftsRequested()),
      onCopyPostData: () => onIntent(const PostCopyPostDataRequested()),
    );
  }
}
