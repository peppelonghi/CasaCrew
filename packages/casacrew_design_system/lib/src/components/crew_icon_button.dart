import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_icon_size.dart';

/// 44×44 circular glass icon button with 20px icon and semantic label (theme-aware).
class CrewIconButton extends StatelessWidget {
  final IconData icon;
  final String semanticLabel;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? iconColor;
  final double size;

  const CrewIconButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    this.onPressed,
    this.backgroundColor,
    this.borderColor,
    this.iconColor,
    this.size = 44,
  });

  /// Smaller button for dense headers (dialogs, sheets, panels).
  static const double compactSize = 36;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final enabled = onPressed != null;
    final effectiveIconColor = enabled
        ? (iconColor ?? scheme.onSurface)
        : scheme.onSurface.withValues(alpha: 0.38);

    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel,
      child: Tooltip(
        message: semanticLabel,
        child: Material(
          color: Colors.transparent,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: Ink(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: backgroundColor ?? crew.glassPanel,
                shape: BoxShape.circle,
                border: Border.all(
                  color: borderColor ?? crew.glassPanelBorder,
                  width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
                ),
              ),
              child: Icon(
                icon,
                size: CasacrewIconSize.m,
                color: effectiveIconColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
