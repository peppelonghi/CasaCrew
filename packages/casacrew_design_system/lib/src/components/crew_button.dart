import 'package:flutter/material.dart';
import '../atomic/crew_avatar.dart';
import '../atomic/crew_text.dart';
import '../particles/crew_glass.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_radius.dart';

/// Visual style for [CrewButton].
enum CrewButtonStyle { primary, secondary, text }

/// Size variants for [CrewButton].
enum CrewButtonSize { regular, large }

/// Pill-shaped button implementing Casa Crew Glass button specs (theme-aware).
class CrewButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final CrewButtonStyle style;
  final CrewButtonSize size;
  final IconData? icon;
  final bool loading;
  final bool destructive;
  final bool enabled;
  final bool expand;

  const CrewButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = CrewButtonStyle.primary,
    this.size = CrewButtonSize.regular,
    this.icon,
    this.loading = false,
    this.destructive = false,
    this.enabled = true,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final isDisabled = !enabled || onPressed == null;
    final effectiveOnTap = (isDisabled || loading) ? null : onPressed;

    final isLarge = size == CrewButtonSize.large;
    final height = isLarge ? 52.0 : CrewShape.minTouch;
    final horizontalPadding = style == CrewButtonStyle.text
        ? 14.0
        : (isLarge ? 28.0 : 20.0);

    Color bgColor;
    Color borderColor;
    Color fgColor;
    List<BoxShadow>? shadows;

    if (isDisabled) {
      bgColor = style == CrewButtonStyle.text
          ? Colors.transparent
          : scheme.onSurface.withValues(alpha: 0.08);
      borderColor = style == CrewButtonStyle.text
          ? Colors.transparent
          : scheme.outlineVariant;
      fgColor = scheme.onSurface.withValues(alpha: 0.38);
      shadows = null;
    } else if (destructive) {
      bgColor = Colors.transparent;
      borderColor = style == CrewButtonStyle.text
          ? Colors.transparent
          : crew.danger.border;
      fgColor = scheme.error;
      shadows = null;
    } else {
      switch (style) {
        case CrewButtonStyle.primary:
          bgColor = scheme.primary;
          borderColor = crew.glassPanelBorder;
          fgColor = scheme.onPrimary;
          shadows = [
            BoxShadow(
              color: crew.glowPrimary,
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ];
        case CrewButtonStyle.secondary:
          bgColor = crew.glassPanel;
          borderColor = crew.glassPanelBorder;
          fgColor = scheme.onSurface;
          shadows = null;
        case CrewButtonStyle.text:
          bgColor = Colors.transparent;
          borderColor = Colors.transparent;
          fgColor = crew.link;
          shadows = null;
      }
    }

    return Semantics(
      button: true,
      enabled: !isDisabled,
      label: label,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: CasacrewRadius.brPill,
          boxShadow: shadows,
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: CasacrewRadius.brPill,
          child: InkWell(
            onTap: effectiveOnTap,
            borderRadius: CasacrewRadius.brPill,
            child: Ink(
              height: height,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: CasacrewRadius.brPill,
                border: Border.all(
                  color: borderColor,
                  width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
                ),
              ),
              child: Row(
                mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (loading) ...[
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        valueColor: AlwaysStoppedAnimation<Color>(fgColor),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ] else if (icon != null) ...[
                    Icon(icon, size: 18, color: fgColor),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CrewText.styleFor(
                        isLarge
                            ? CrewTextRole.titleMedium
                            : CrewTextRole.labelLarge,
                        context: context,
                        color: fgColor,
                      ),
                    ),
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

/// Floating glass launcher pill for the assistant ("Chiedi a Platinotto").
class CrewAssistantLauncher extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  const CrewAssistantLauncher({
    super.key,
    required this.label,
    this.icon = Icons.auto_awesome_outlined,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        borderRadius: CasacrewRadius.brPill,
        child: InkWell(
          onTap: onPressed,
          borderRadius: CasacrewRadius.brPill,
          child: CrewGlass(
            borderRadius: CasacrewRadius.brPill,
            borderColor: crew.link.withValues(alpha: 0.45),
            padding: const EdgeInsets.fromLTRB(8, 6, 20, 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CrewAvatar(
                  icon: icon,
                  size: 36,
                  iconColor: crew.link,
                ),
                const SizedBox(width: 10),
                CrewText.titleMedium(
                  label,
                  color: scheme.onSurface,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
