import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_icon_size.dart';
import '../tokens/casacrew_radius.dart';
import '../tokens/casacrew_spacing.dart';
import 'crew_dashed_border.dart';

/// Dashed tile that opens a file or photo picker.
class CrewUploadTile extends StatelessWidget {
  final String title;
  final String helperText;
  final VoidCallback? onTap;
  final IconData icon;

  const CrewUploadTile({
    super.key,
    required this.title,
    required this.helperText,
    required this.onTap,
    this.icon = Icons.image_outlined,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final isEnabled = onTap != null;
    final titleColor = isEnabled
        ? scheme.onSurface
        : scheme.onSurface.withValues(alpha: 0.38);

    return Semantics(
      button: true,
      enabled: isEnabled,
      child: CustomPaint(
        foregroundPainter: CrewDashedBorderPainter(color: crew.fieldBorder),
        child: Material(
          color: crew.fieldFill,
          borderRadius: CasacrewRadius.brField,
          child: InkWell(
            onTap: onTap,
            borderRadius: CasacrewRadius.brField,
            child: Padding(
              padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
              child: Row(
                children: [
                  Icon(icon, size: CasacrewIconSize.l, color: crew.textSecondary),
                  const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CrewText.titleSmall(title, color: titleColor),
                        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                        CrewText.bodySmall(helperText),
                      ],
                    ),
                  ),
                  const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                  Icon(
                    Icons.file_upload_outlined,
                    size: CasacrewIconSize.m,
                    color: crew.textSecondary,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
