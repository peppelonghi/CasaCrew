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
  final VoidCallback onPreparePost;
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CrewText.labelSmall(l10n.studioPreviewEyebrow),
              CrewText.bodySmall(dimensions),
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
                  enabled: ready,
                  onPressed: ready ? onPreparePost : null,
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
}
