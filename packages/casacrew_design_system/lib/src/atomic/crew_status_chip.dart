import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_radius.dart';
import 'crew_text.dart';

/// Semantic tones for `CrewStatusChip` and `CrewRoleBadge`.
enum CrewStatusTone { success, warning, info, neutral, error }

/// Status pill with leading colored dot and explicit text label (theme-aware).
class CrewStatusChip extends StatelessWidget {
  final String label;
  final CrewStatusTone tone;
  final bool showDot;
  final Color? backgroundColor;

  const CrewStatusChip({
    super.key,
    required this.label,
    this.tone = CrewStatusTone.info,
    this.showDot = true,
    this.backgroundColor,
  });

  static CrewTone _toneOf(CrewColors crew, CrewStatusTone tone) {
    return switch (tone) {
      CrewStatusTone.success => crew.success,
      CrewStatusTone.warning => crew.warning,
      CrewStatusTone.info => crew.info,
      CrewStatusTone.neutral => crew.neutral,
      CrewStatusTone.error => crew.danger,
    };
  }

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final palette = _toneOf(crew, tone);

    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: backgroundColor ?? palette.bg,
        borderRadius: CasacrewRadius.brPill,
        border: Border.all(
          color: palette.border,
          width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: palette.fg,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          CrewText.labelMedium(
            label,
            color: palette.fg,
          ),
        ],
      ),
    );
  }
}

/// Role pill badge without a status dot (e.g., Owner, Manager, Agent).
class CrewRoleBadge extends StatelessWidget {
  final String label;
  final CrewStatusTone tone;

  const CrewRoleBadge({
    super.key,
    required this.label,
    this.tone = CrewStatusTone.info,
  });

  @override
  Widget build(BuildContext context) {
    return CrewStatusChip(
      label: label,
      tone: tone,
      showDot: false,
    );
  }
}
