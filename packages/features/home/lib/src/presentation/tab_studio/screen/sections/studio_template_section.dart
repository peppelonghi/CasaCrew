import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../../studio_shared/studio_template_gallery.dart';
import '../../event/studio_event.dart';
import '../../uimodel/studio_state.dart';
import '../studio_graphic_spec.dart';

/// "Template e post" di Studio Grafiche: la galleria comune con le
/// miniature dell'immobile.
class StudioTemplateSection extends StatelessWidget {
  const StudioTemplateSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final StudioData data;
  final void Function(StudioIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return StudioTemplateGallery(
      templates: data.templates,
      selectedId: data.templateId,
      failed: data.templatesFailed,
      thumbnailFor: (t) => studioTemplateThumbnail(data, t, l10n: l10n),
      onSelected: (id) => onIntent(StudioTemplateSelected(id)),
      onRetry: () => onIntent(const InitStudio()),
    );
  }
}
