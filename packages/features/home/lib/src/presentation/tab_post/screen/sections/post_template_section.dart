import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../../studio_shared/studio_template_gallery.dart';
import '../../event/post_event.dart';
import '../../uimodel/post_state.dart';
import '../post_graphic_spec.dart';

/// Template di Contenuti social: la galleria comune con le miniature del post.
class PostTemplateSection extends StatelessWidget {
  const PostTemplateSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final PostData data;
  final void Function(PostIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return StudioTemplateGallery(
      templates: data.templates,
      selectedId: data.templateId,
      failed: data.templatesFailed,
      thumbnailFor: (t) => postTemplateThumbnail(data, t, l10n: l10n),
      onSelected: (id) => onIntent(PostTemplateSelected(id)),
      onRetry: () => onIntent(const InitPost()),
    );
  }
}
