import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../../studio_shared/studio_preview_panel.dart';
import '../../event/studio_event.dart';
import '../../uimodel/studio_enum_l10n.dart';
import '../../uimodel/studio_state.dart';
import '../studio_graphic_spec.dart';

/// Anteprima di Studio Grafiche: il pannello comune con i testi e gli
/// avvisi dell'immobile.
class StudioPreviewSection extends StatelessWidget {
  const StudioPreviewSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final StudioData data;
  final void Function(StudioIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final hasHeader = data.hasRequiredPreviewHeader;
    return StudioPreviewPanel(
      spec: studioGraphicSpec(data, l10n: l10n),
      format: data.graphicFormat,
      title: hasHeader ? data.title : l10n.studioPreviewEmptyTitle,
      subtitle: hasHeader
          ? '${data.city}${data.area.isNotEmpty ? ' · ${data.area}' : ''}'
          : l10n.studioPreviewEmptySubtitle,
      hasPhoto: data.coverImageUrl != null,
      cropX: data.cropX,
      cropY: data.cropY,
      canDownload: data.canDownload,
      isExporting: data.isExporting,
      isSavingDraft: data.isSavingDraft,
      warnings: [
        if (data.hasInvalidNumbers) l10n.studioErrNumbersSummary,
        if (data.firstPostIssue case final issue?) issue.label(l10n),
      ],
      onFormatChanged: (f) =>
          onIntent(StudioPostOptionsChanged(graphicFormat: f)),
      onCropChanged: ({x, y}) =>
          onIntent(StudioPostOptionsChanged(cropX: x, cropY: y)),
      onDemoRequested: () => onIntent(const StudioDemoDataRequested()),
      onDownload: (format, copy) =>
          onIntent(StudioExportRequested(copy: copy, format: format)),
      onPreparePost: (copy) => onIntent(
        StudioPrepareSocialPostRequested(
          caption: data.socialCaption(l10n),
          copy: copy,
        ),
      ),
      onSaveDraft: (copy) => onIntent(
        StudioSaveDraftRequested(caption: data.socialCaption(l10n), copy: copy),
      ),
      onOpenDrafts: () => onIntent(const StudioOpenDraftsRequested()),
      onCopyPostData: () => onIntent(const StudioCopyPostDataRequested()),
    );
  }
}
