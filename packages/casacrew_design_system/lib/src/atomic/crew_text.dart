import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

/// Typographic roles for the Casa Crew Glass design system (Inter).
enum CrewTextRole {
  displayLarge,
  displayMedium,
  displaySmall,
  headlineLarge,
  headlineMedium,
  headlineSmall,
  titleLarge,
  titleMedium,
  titleSmall,
  bodyLarge,
  bodyMedium,
  bodySmall,
  labelLarge,
  labelMedium,
  labelSmall,
  brand,
}

/// Text widget implementing the Casa Crew Glass Material 3 + Brand type scale (theme-aware).
class CrewText extends StatelessWidget {
  final String text;
  final CrewTextRole role;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool tabularFigures;

  const CrewText(
    this.text, {
    super.key,
    required this.role,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  });

  const CrewText.displayLarge(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.displayLarge;

  const CrewText.displayMedium(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = true,
  }) : role = CrewTextRole.displayMedium;

  const CrewText.displaySmall(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.displaySmall;

  const CrewText.headlineLarge(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.headlineLarge;

  const CrewText.headlineMedium(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.headlineMedium;

  const CrewText.headlineSmall(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.headlineSmall;

  const CrewText.titleLarge(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.titleLarge;

  const CrewText.titleMedium(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.titleMedium;

  const CrewText.titleSmall(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.titleSmall;

  const CrewText.bodyLarge(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.bodyLarge;

  const CrewText.bodyMedium(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.bodyMedium;

  const CrewText.bodySmall(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.bodySmall;

  const CrewText.labelLarge(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.labelLarge;

  const CrewText.labelMedium(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.labelMedium;

  const CrewText.labelSmall(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.labelSmall;

  const CrewText.brand(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.tabularFigures = false,
  }) : role = CrewTextRole.brand;

  static TextStyle styleFor(
    CrewTextRole role, {
    BuildContext? context,
    Color? color,
    bool tabularFigures = false,
  }) {
    final scheme = context != null ? Theme.of(context).colorScheme : null;
    final crew = context != null
        ? (Theme.of(context).extension<CrewColors>() ?? CrewColors.dark)
        : CrewColors.dark;
    final primary = scheme?.onSurface ?? const Color(0xFFF5F6F9);
    final secondary = crew.textSecondary;

    final base = switch (role) {
      CrewTextRole.displayLarge => TextStyle(
        fontSize: 57,
        height: 64 / 57,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.5,
        color: primary,
      ),
      CrewTextRole.displayMedium => TextStyle(
        fontSize: 45,
        height: 52 / 45,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.2,
        color: primary,
      ),
      CrewTextRole.displaySmall => TextStyle(
        fontSize: 36,
        height: 44 / 36,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.9,
        color: primary,
      ),
      CrewTextRole.headlineLarge => TextStyle(
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.8,
        color: primary,
      ),
      CrewTextRole.headlineMedium => TextStyle(
        fontSize: 28,
        height: 36 / 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        color: primary,
      ),
      CrewTextRole.headlineSmall => TextStyle(
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: primary,
      ),
      CrewTextRole.titleLarge => TextStyle(
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
        color: primary,
      ),
      CrewTextRole.titleMedium => TextStyle(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: primary,
      ),
      CrewTextRole.titleSmall => TextStyle(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: primary,
      ),
      CrewTextRole.bodyLarge => TextStyle(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
        color: primary,
      ),
      CrewTextRole.bodyMedium => TextStyle(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
        color: primary,
      ),
      CrewTextRole.bodySmall => TextStyle(
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.2,
        color: secondary,
      ),
      CrewTextRole.labelLarge => TextStyle(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: primary,
      ),
      CrewTextRole.labelMedium => TextStyle(
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: primary,
      ),
      CrewTextRole.labelSmall => TextStyle(
        fontSize: 11,
        height: 16 / 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
        color: secondary,
      ),
      CrewTextRole.brand => TextStyle(
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 2.9,
        color: secondary,
      ),
    };

    return GoogleFonts.inter(
      textStyle: base.copyWith(
        color: color ?? base.color,
        fontFeatures: tabularFigures
            ? const [FontFeature.tabularFigures()]
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: styleFor(
        role,
        context: context,
        color: color,
        tabularFigures: tabularFigures,
      ),
    );
  }
}
