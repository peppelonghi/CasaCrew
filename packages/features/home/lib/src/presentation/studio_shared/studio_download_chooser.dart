import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

/// "Come vuoi scaricare?": PNG o JPG. Pannello dal basso in compact,
/// dialog centrato negli altri casi. Null se l'utente annulla.
Future<GraphicExportFormat?> showStudioDownloadChooser(
  BuildContext context, {
  required String formatLabel,
}) {
  Widget content(BuildContext ctx) => _DownloadChooser(formatLabel: formatLabel);
  if (MediaQuery.sizeOf(context).width < CrewBreakpoints.compactMax) {
    return showModalBottomSheet<GraphicExportFormat>(
      context: context,
      useRootNavigator: true,
      builder: content,
    );
  }
  return showDialog<GraphicExportFormat>(
    context: context,
    builder: (ctx) => Dialog(
      backgroundColor: CrewPalette.transparent,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: CrewBreakpoints.dialogWidth,
        ),
        child: content(ctx),
      ),
    ),
  );
}

class _DownloadChooser extends StatelessWidget {
  const _DownloadChooser({required this.formatLabel});

  final String formatLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    void pick(GraphicExportFormat? format) => Navigator.of(context).pop(format);
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CrewText.titleMedium(l10n.studioDownloadChooserTitle),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
            CrewText.bodySmall(formatLabel),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewListRow(
              title: l10n.studioExportPngLabel,
              subtitle: l10n.studioDownloadPngSubtitle,
              trailing: CrewStatusChip(
                label: l10n.studioDownloadRecommended,
                tone: CrewStatusTone.info,
                showDot: false,
              ),
              onTap: () => pick(GraphicExportFormat.png),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewListRow(
              title: l10n.studioExportJpgLabel,
              subtitle: l10n.studioDownloadJpgSubtitle,
              onTap: () => pick(GraphicExportFormat.jpg),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewButton(
              label: l10n.studioDownloadCancel,
              style: CrewButtonStyle.text,
              onPressed: () => pick(null),
            ),
          ],
        ),
      ),
    );
  }
}
