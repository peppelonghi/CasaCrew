import 'package:flutter/material.dart' show Brightness, ThemeData;
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/models/graphic_template.dart';

/// Semantic color and typography tokens for rendering a graphic template.
class GraphicTheme {
  const GraphicTheme({
    required this.fontFamily,
    required this.titleSize,
    required this.paper,
    required this.ink,
    required this.inkMuted,
    required this.accent,
    required this.onAccent,
    required this.logoPaper,
    required this.divider,
  });

  factory GraphicTheme.fromStyle(TemplateStyle style) {
    final onAccent =
        ThemeData.estimateBrightnessForColor(style.accent) == Brightness.dark
            ? const Color(0xFFFFFFFF)
            : const Color(0xFF111111);
    return GraphicTheme(
      fontFamily: style.fontFamily,
      titleSize: style.titleSize,
      paper: style.paper,
      ink: style.ink,
      inkMuted: style.ink.withValues(alpha: 0.72),
      accent: style.accent,
      onAccent: onAccent,
      logoPaper: const Color(0xFFF7F5EF),
      divider: style.layout == TemplateLayout.classic
          ? const Color(0xFF345285)
          : style.ink.withValues(alpha: 0.2),
    );
  }

  final String fontFamily;
  final double titleSize;
  final Color paper;
  final Color ink;
  final Color inkMuted;
  final Color accent;
  final Color onAccent;
  final Color logoPaper;
  final Color divider;

  TextStyle textStyle(
    double fontSize, {
    Color? color,
    bool bold = false,
    double height = 1.0,
    double? letterSpacing,
  }) =>
      GoogleFonts.getFont(
        fontFamily,
        fontSize: fontSize,
        fontWeight: bold ? FontWeight.w800 : FontWeight.w400,
        color: color ?? ink,
        height: height,
        letterSpacing: letterSpacing,
      );
}
