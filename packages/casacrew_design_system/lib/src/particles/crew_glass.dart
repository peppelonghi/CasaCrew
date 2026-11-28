import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_radius.dart';

/// Glass surface hierarchy for Casa Crew Glass.
enum CrewGlassLevel {
  /// Cards, navigation bars, sidebars (blur 24).
  panel,

  /// Dialogs, menus, sheets, floating chat (blur 28).
  overlay,

  /// Solid fallback (no blur) for reduced transparency or low-end devices.
  solid,
}

/// Glassmorphic surface container implementing `CrewGlass` (dark & light aware).
class CrewGlass extends StatelessWidget {
  final Widget child;
  final CrewGlassLevel level;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;
  final double? width;
  final double? height;
  final Clip clipBehavior;

  const CrewGlass({
    super.key,
    required this.child,
    this.level = CrewGlassLevel.panel,
    this.borderRadius = CasacrewRadius.brPanel,
    this.padding,
    this.borderColor,
    this.width,
    this.height,
    this.clipBehavior = Clip.antiAlias,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveLevel = MediaQuery.maybeHighContrastOf(context) == true
        ? CrewGlassLevel.solid
        : level;

    if (effectiveLevel == CrewGlassLevel.solid) {
      return Container(
        width: width,
        height: height,
        padding: padding,
        clipBehavior: clipBehavior,
        decoration: BoxDecoration(
          color: crew.glassSolid,
          borderRadius: borderRadius,
          border: Border.all(
            color: borderColor ?? crew.glassPanelBorder,
            width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
          ),
        ),
        child: child,
      );
    }

    final isOverlay = effectiveLevel == CrewGlassLevel.overlay;
    final blurSigma = isOverlay ? CrewBlur.overlay : CrewBlur.panel;
    final baseColor = isOverlay ? crew.glassOverlay : crew.glassPanel;
    final defaultBorder =
        isOverlay ? crew.glassOverlayBorder : crew.glassPanelBorder;

    final gradient = isDark
        ? LinearGradient(
            begin: isOverlay ? const Alignment(-0.8, -0.6) : Alignment.topLeft,
            end: isOverlay ? const Alignment(0.8, 0.6) : Alignment.bottomRight,
            colors: isOverlay
                ? const [
                    Color(0x17FFFFFF),
                    Color(0x05FFFFFF),
                    Color(0x0DFFFFFF),
                  ]
                : const [
                    Color(0x1AFFFFFF),
                    Color(0x08FFFFFF),
                    Color(0x0FFFFFFF),
                  ],
            stops: const [0.0, 0.48, 1.0],
          )
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withValues(alpha: isOverlay ? 0.35 : 0.45),
              Colors.white.withValues(alpha: 0.08),
              Colors.white.withValues(alpha: 0.22),
            ],
            stops: const [0.0, 0.5, 1.0],
          );

    final shadows = [
      BoxShadow(
        color: crew.glassShadow,
        blurRadius: isOverlay ? 64 : 38,
        offset: Offset(0, isOverlay ? 24 : 14),
      ),
    ];

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: shadows,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        clipBehavior: clipBehavior,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: baseColor,
              gradient: gradient,
              borderRadius: borderRadius,
              border: Border.all(
                color: borderColor ?? defaultBorder,
                width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
