import 'dart:ui';

import 'package:flutter/widgets.dart';

import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_radius.dart';

/// Thin dashed outline, drawn on top of a child as a foreground painter.
class CrewDashedBorderPainter extends CustomPainter {
  static const double _dash = 6;
  static const double _gap = 4;

  final Color color;
  final BorderRadius borderRadius;

  const CrewDashedBorderPainter({
    required this.color,
    this.borderRadius = CasacrewRadius.brField,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = CasacrewBorderWidth.kCasacrewBorderWidthThin;
    final outline = Path()
      ..addRRect(borderRadius.toRRect(Offset.zero & size).deflate(0.5));

    for (final PathMetric metric in outline.computeMetrics()) {
      for (var start = 0.0; start < metric.length; start += _dash + _gap) {
        canvas.drawPath(metric.extractPath(start, start + _dash), paint);
      }
    }
  }

  @override
  bool shouldRepaint(CrewDashedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.borderRadius != borderRadius;
}
