import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import 'graphic_l10n.dart';
import 'studio_download_chooser.dart';

/// Colonna anteprima comune ai due tab: formato, grafica, inquadratura,
/// avvisi, "Scarica" con scelta PNG/JPG e azioni social. Non conosce i
/// viewmodel: riceve i valori e richiama i callback.
class StudioPreviewPanel extends StatelessWidget {
  const StudioPreviewPanel({
    super.key,
    required this.spec,
    required this.format,
    required this.title,
    required this.subtitle,
    required this.hasPhoto,
    required this.cropX,
    required this.cropY,
    required this.canDownload,
    required this.isExporting,
    required this.isSavingDraft,
    required this.onFormatChanged,
    required this.onCropChanged,
    required this.onDemoRequested,
    required this.onDownload,
    required this.onPreparePost,
    required this.onSaveDraft,
    required this.onOpenDrafts,
    required this.onCopyPostData,
    this.warnings = const [],
  });

  /// Null se manca la foto o il template non è disegnabile.
  final GraphicSpec? spec;
  final GraphicFormat format;
  final String title;
  final String subtitle;
  final bool hasPhoto;
  final double cropX;
  final double cropY;

  /// Il contenuto è valido (il testo che non sta lo controlla il pannello).
  final bool canDownload;
  final bool isExporting;
  final bool isSavingDraft;

  /// Avvisi del tab, mostrati sopra "Scarica".
  final List<String> warnings;

  final ValueChanged<GraphicFormat> onFormatChanged;
  final void Function({double? x, double? y}) onCropChanged;
  final VoidCallback onDemoRequested;
  final void Function(GraphicExportFormat format, GraphicCopy copy) onDownload;
  final ValueChanged<GraphicCopy> onPreparePost;
  final ValueChanged<GraphicCopy> onSaveDraft;
  final VoidCallback onOpenDrafts;
  final VoidCallback onCopyPostData;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final spec = this.spec;
    // Misura con lo stesso font e le stesse scatole del template.
    final textOverflow = spec == null ? null : graphicTextFit(spec).overflow;
    final ready = canDownload && spec != null && textOverflow == null;
    final size = format.size;
    final dimensions = l10n.studioPreviewDimensions(
      size.width.toInt(),
      size.height.toInt(),
    );

    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(child: CrewText.labelSmall(l10n.studioPreviewEyebrow)),
              CrewText.bodySmall(dimensions),
              if (spec != null) ...[
                const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
                CrewIconButton(
                  icon: Icons.open_in_full_rounded,
                  semanticLabel: l10n.studioPreviewExpandAction,
                  size: CrewIconButton.compactSize,
                  onPressed: () => _showExpandedPreview(
                    context,
                    spec: spec,
                    title: title,
                    dimensions: dimensions,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          // Formato della grafica: si sceglie guardando l'anteprima.
          CrewSegmentedControl<GraphicFormat>(
            selected: format,
            onChanged: onFormatChanged,
            options: [
              for (final f in GraphicFormat.values)
                CrewOptionItem(value: f, label: f.localizedLabel(l10n)),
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
                CrewText.titleMedium(title),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                CrewText.bodySmall(subtitle),
                // Come la vecchia app: solo quando manca la foto.
                if (!hasPhoto) ...[
                  const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                  CrewButton(
                    label: l10n.studioTryDemoAction,
                    style: CrewButtonStyle.secondary,
                    onPressed: onDemoRequested,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          // Inquadratura: si sposta la foto guardando la grafica.
          CrewText.labelSmall(l10n.studioCropTitle),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewSlider(
            label: l10n.studioCropXLabel,
            valueLabel: l10n.studioPercentValue(cropX.round()),
            value: cropX,
            onChanged: (v) => onCropChanged(x: v),
          ),
          CrewSlider(
            label: l10n.studioCropYLabel,
            valueLabel: l10n.studioPercentValue(cropY.round()),
            value: cropY,
            onChanged: (v) => onCropChanged(y: v),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          if (textOverflow != null) ...[
            CrewInlineNotice(
              tone: CrewNoticeTone.error,
              message: textOverflow == GraphicOverflow.signature
                  ? l10n.postErrSignatureTooLong
                  : l10n.studioErrTextTooLong,
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          ],
          for (final warning in warnings) ...[
            CrewInlineNotice(tone: CrewNoticeTone.warning, message: warning),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          ],
          // Un solo "Scarica": PNG o JPG si scelgono dopo.
          CrewButton(
            label: l10n.studioDownloadAction,
            style: CrewButtonStyle.primary,
            expand: true,
            enabled: ready && !isExporting,
            onPressed: ready && !isExporting
                ? () async {
                    final chosen = await showStudioDownloadChooser(
                      context,
                      formatLabel:
                          '${format.localizedLabel(l10n)} · $dimensions',
                    );
                    if (chosen != null) onDownload(chosen, spec.copy);
                  }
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
                  enabled: ready && !isSavingDraft,
                  onPressed: ready && !isSavingDraft
                      ? () => onPreparePost(spec.copy)
                      : null,
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              Expanded(
                child: CrewButton(
                  label: l10n.studioSaveDraft,
                  style: CrewButtonStyle.secondary,
                  expand: true,
                  enabled: ready && !isSavingDraft,
                  onPressed: ready && !isSavingDraft
                      ? () => onSaveDraft(spec.copy)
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
              onPressed: onOpenDrafts,
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodySmall(l10n.studioPreviewFooter),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          Center(
            child: CrewButton(
              label: l10n.studioCopyPostData,
              style: CrewButtonStyle.text,
              enabled: ready,
              onPressed: ready ? onCopyPostData : null,
            ),
          ),
        ],
      ),
    );
  }

  static Future<void> _showExpandedPreview(
    BuildContext context, {
    required GraphicSpec spec,
    required String title,
    required String dimensions,
  }) {
    Widget content(BuildContext ctx) => _ExpandedPreviewSheet(
      spec: spec,
      title: title,
      dimensions: dimensions,
    );
    if (MediaQuery.sizeOf(context).width < CrewBreakpoints.compactMax) {
      return showModalBottomSheet<void>(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        backgroundColor: CrewPalette.transparent,
        builder: content,
      );
    }
    return showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: CrewPalette.transparent,
        insetPadding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: CrewBreakpoints.previewMaxWidth),
          child: content(ctx),
        ),
      ),
    );
  }
}

class _ExpandedPreviewSheet extends StatelessWidget {
  const _ExpandedPreviewSheet({
    required this.spec,
    required this.title,
    required this.dimensions,
  });

  final GraphicSpec spec;
  final String title;
  final String dimensions;

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.sizeOf(context).height * 0.85;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: CrewGlass(
        borderRadius: CasacrewRadius.brPanel,
        padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CrewText.titleMedium(title),
                        CrewText.bodySmall(dimensions),
                      ],
                    ),
                  ),
                  const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
                  CrewIconButton(
                    icon: Icons.close,
                    semanticLabel: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    size: CrewIconButton.compactSize,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              Flexible(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 3,
                  child: Center(child: GraphicPreview(spec: spec)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
