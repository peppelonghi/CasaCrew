import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_icon_size.dart';
import 'crew_text.dart';

/// Circular avatar badge (initials or icon) used in list rows, action cards, and launchers.
class CrewAvatar extends StatelessWidget {
  final String? initials;
  final IconData? icon;
  final double size;
  final Color? iconColor;
  final Color? backgroundColor;
  final Color? borderColor;

  const CrewAvatar({
    super.key,
    this.initials,
    this.icon,
    this.size = 40,
    this.iconColor,
    this.backgroundColor,
    this.borderColor,
  }) : assert(initials != null || icon != null);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final fg = iconColor ?? scheme.onSecondaryContainer;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? scheme.secondaryContainer,
        shape: BoxShape.circle,
        border: Border.all(
          color: borderColor ?? crew.glassPanelBorder,
          width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
        ),
      ),
      alignment: Alignment.center,
      child: icon != null
          ? Icon(icon, size: CasacrewIconSize.m, color: fg)
          : CrewText.labelMedium(initials ?? '', color: fg),
    );
  }
}
