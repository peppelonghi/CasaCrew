import 'package:flutter/material.dart' show Brightness, ThemeData;
import 'package:flutter/widgets.dart';

import '../../data/font/graphic_fonts.dart';

import '../../domain/models/graphic_template.dart';

/// Semantic color and typography tokens for rendering a graphic template.
class GraphicTheme {
  const GraphicTheme({
    required this.font,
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
      font: style.font,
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

  final GraphicFont font;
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
  }) => TextStyle(
    fontFamily: font.family,
    package: graphicsPackage,
    fontSize: fontSize,
    fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    color: color ?? ink,
    height: height,
    letterSpacing: letterSpacing,
  );
}
