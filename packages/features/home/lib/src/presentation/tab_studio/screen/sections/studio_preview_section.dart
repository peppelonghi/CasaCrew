import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/studio_event.dart';
import '../../uimodel/studio_enum_l10n.dart';
import '../../uimodel/studio_state.dart';
import '../studio_graphic_spec.dart';

/// Colonna anteprima, download e azioni social.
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
    final spec = studioGraphicSpec(data, l10n: l10n);
    final canDownload = data.canDownload && spec != null;
    final formatSize = data.graphicFormat.size;

    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CrewText.labelSmall(l10n.studioPreviewEyebrow),
              CrewText.bodySmall(
                l10n.studioPreviewDimensions(
                  formatSize.width.toInt(),
                  formatSize.height.toInt(),
                ),
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewGlass(
            borderRadius: CasacrewRadius.brField,
            padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (spec != null)
                  GraphicPreview(spec: spec)
                else
                  const Icon(Icons.image_outlined, size: CasacrewIconSize.xl),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                CrewText.titleMedium(
                  data.canDownload ? data.title : l10n.studioPreviewEmptyTitle,
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                CrewText.bodySmall(
                  data.canDownload
                      ? '${data.city}${data.area.isNotEmpty ? ' · ${data.area}' : ''}'
                      : l10n.studioPreviewEmptySubtitle,
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                CrewButton(
                  label: l10n.studioTryDemoAction,
                  style: CrewButtonStyle.secondary,
                  onPressed: () => onIntent(const StudioDemoDataRequested()),
                ),
              ],
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          if (data.hasInvalidNumbers) ...[
            CrewInlineNotice(
              tone: CrewNoticeTone.warning,
              message: l10n.studioErrNumbersSummary,
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
            Center(
              child: CrewButton(
                label: l10n.studioGoToPropertyAction,
                style: CrewButtonStyle.text,
                onPressed: () =>
                    onIntent(const StudioSectionChanged(StudioSection.property)),
              ),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          ],
          if (data.postValidationError case final validationError?) ...[
            CrewInlineNotice(
              tone: CrewNoticeTone.warning,
              message: validationError.label(l10n),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
            Center(
              child: CrewButton(
                label: l10n.studioGoToTemplateAction,
                style: CrewButtonStyle.text,
                onPressed: () =>
                    onIntent(const StudioSectionChanged(StudioSection.template)),
              ),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          ],
          CrewSegmentedControl<GraphicExportFormat>(
            selected: data.exportFormat,
            onChanged: (format) => onIntent(StudioExportFormatChanged(format)),
            options: [
              CrewOptionItem(
                value: GraphicExportFormat.png,
                label: l10n.studioExportPngLabel,
              ),
              CrewOptionItem(
                value: GraphicExportFormat.jpg,
                label: l10n.studioExportJpgLabel,
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewButton(
            label: l10n.studioDownloadAction,
            style: CrewButtonStyle.primary,
            expand: true,
            enabled: canDownload && !data.isExporting,
            onPressed: canDownload && !data.isExporting
                ? () => onIntent(StudioExportRequested(copy: spec.copy))
                : null,
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          Row(
            children: [
              Expanded(
                child: CrewButton(
                  label: l10n.studioPreparePost,
                  style: CrewButtonStyle.secondary,
                  expand: true,
                  enabled: canDownload,
                  onPressed: canDownload
                      ? () => onIntent(const StudioPrepareSocialPostRequested())
                      : null,
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              Expanded(
                child: CrewButton(
                  label: l10n.studioSaveDraft,
                  style: CrewButtonStyle.secondary,
                  expand: true,
                  enabled: canDownload && !data.isSavingDraft,
                  onPressed: canDownload && !data.isSavingDraft
                      ? () => onIntent(
                          StudioSaveDraftRequested(
                            caption: data.socialCaption(l10n),
                            copy: spec.copy,
                          ),
                        )
                      : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          Center(
            child: CrewButton(
              label: l10n.studioMyDraftsLink,
              style: CrewButtonStyle.text,
              onPressed: () {},
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodySmall(l10n.studioPreviewFooter),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          Center(
            child: CrewButton(
              label: l10n.studioCopyPostData,
              style: CrewButtonStyle.text,
              enabled: canDownload,
              onPressed: canDownload
                  ? () => onIntent(const StudioCopyPostDataRequested())
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
