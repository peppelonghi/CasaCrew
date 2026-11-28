import 'dart:ui';
import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_icon_size.dart';
import '../tokens/casacrew_radius.dart';
import '../tokens/casacrew_spacing.dart';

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
        foregroundPainter: _DashedBorderPainter(color: crew.fieldBorder),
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

class _DashedBorderPainter extends CustomPainter {
  static const double _dash = 6;
  static const double _gap = 4;

  final Color color;

  const _DashedBorderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = CasacrewBorderWidth.kCasacrewBorderWidthThin;
    final outline = Path()
      ..addRRect(CasacrewRadius.brField.toRRect(Offset.zero & size).deflate(0.5));

    for (final PathMetric metric in outline.computeMetrics()) {
      for (var start = 0.0; start < metric.length; start += _dash + _gap) {
        canvas.drawPath(metric.extractPath(start, start + _dash), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color;
}
