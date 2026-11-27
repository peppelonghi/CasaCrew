import 'dart:math';
import 'package:flutter/material.dart';

import '../atomic/casacrew_text.dart';
import '../base/model/text_ui_model.dart';
import '../tokens/casacrew_spacing.dart';

class CasacrewCircularGauge extends StatefulWidget {
  final double? value;
  final TextUiModel? subtitle;
  final ValueChanged<double>? onChanged;

  const CasacrewCircularGauge({
    super.key,
    required this.value,
    this.subtitle,
    this.onChanged,
  });

  @override
  State<CasacrewCircularGauge> createState() => _CasacrewCircularGaugeState();
}

class _CasacrewCircularGaugeState extends State<CasacrewCircularGauge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    final target = widget.value ?? 0.0;
    _animation = Tween<double>(
      begin: 0.0,
      end: target,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant CasacrewCircularGauge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      final oldTarget = oldWidget.value ?? 0.0;
      final newTarget = widget.value ?? 0.0;
      if (widget.onChanged != null) {
        // In modalita interattiva, rispondi istantaneamente senza animazione
        _animation = ConstantTween<double>(newTarget).animate(_controller);
      } else {
        // In sola lettura (es. letture sensore), anima transizione
        _animation = Tween<double>(begin: oldTarget, end: newTarget).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
        );
        _controller.reset();
        _controller.forward();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handlePan(Offset localPosition, Size size) {
    if (widget.onChanged == null) return;
    final center = Offset(size.width / 2, size.height / 2);
    final dx = localPosition.dx - center.dx;
    final dy = localPosition.dy - center.dy;

    // Angolo in radianti, 0 a 3 o'clock
    double angle = atan2(dy, dx);

    // Normalizziamo l'angolo in gradi (0 - 360), dove 0 è a destra (3 o'clock)
    double angleDegrees = angle * 180 / pi;
    if (angleDegrees < 0) {
      angleDegrees += 360;
    }

    // Il nostro gauge parte da 150 gradi e finisce a 30 (390) gradi
    // Sweep = 240 gradi.
    // Shiftiamo di 150 gradi.
    double shifted = angleDegrees - 150;
    if (shifted < 0) shifted += 360;

    double percent = shifted / 240.0;
    if (percent > 1.0) {
      // Se siamo nella "zona morta" (30-150), agganciamo a 0 o 100
      if (percent < 1.25) {
        percent = 1.0;
      } else {
        percent = 0.0;
      }
    }

    widget.onChanged!(percent * 100.0);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final animatedValue = _animation.value;
        return LayoutBuilder(
          builder: (context, constraints) {
            final size = constraints.maxWidth;
            final hasOnChanged = widget.onChanged != null;

            Widget content = Container(
              width: size,
              height: size,
              color: Colors
                  .transparent, // Necessario per prendere i tocchi su tutto il quadrato
              child: CustomPaint(
                painter: _GaugePainter(
                  value: animatedValue,
                  colorScheme: Theme.of(context).colorScheme,
                  hasThumb: hasOnChanged,
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CasacrewText(
                        PlainTextUiModel(
                          widget.value == null
                              ? '--%'
                              : '${animatedValue.round()}%',
                        ),
                        role: CasacrewTextRole.display,
                        size: CasacrewTextSize.large,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      if (widget.subtitle != null) ...[
                        const SizedBox(
                          height: CasacrewSpacing.kCasacrewSpacingXS,
                        ),
                        CasacrewText(
                          widget.subtitle!,
                          role: CasacrewTextRole.body,
                          size: CasacrewTextSize.small,
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );

            if (hasOnChanged) {
              return GestureDetector(
                onPanUpdate: (details) =>
                    _handlePan(details.localPosition, Size(size, size)),
                onPanDown: (details) =>
                    _handlePan(details.localPosition, Size(size, size)),
                child: content,
              );
            }

            return content;
          },
        );
      },
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double value;
  final ColorScheme colorScheme;
  final bool hasThumb;

  _GaugePainter({
    required this.value,
    required this.colorScheme,
    required this.hasThumb,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 16;

    // Angoli globali
    const startAngle = 5 * pi / 6;
    const sweepAngle = 4 * pi / 3;

    // Salviamo lo stato del canvas e ruotiamo per evitare bug di allineamento del gradiente (center-shift)
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(startAngle);

    // Il rect locale è centrato su (0,0)
    final localRect = Rect.fromCircle(center: Offset.zero, radius: radius);

    // Disegna la traccia di base (sfondo dell'arco)
    final trackPaint = Paint()
      ..color = colorScheme.onSurface.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(localRect, 0.0, sweepAngle, false, trackPaint);

    // Disegna l'arco riempito con gradiente
    final progressSweep = sweepAngle * (value / 100);

    // Per evitare che il cap iniziale arrotondato peschi il colore di fine corsa del SweepGradient
    // (perché a causa dello StrokeCap va leggermente a valori negativi di radianti),
    // definiamo il gradiente da -pi/4 (ovvero -45°) a sweepAngle, forzando il colore primario
    // da -45° fino all'inizio effettivo (0°).
    final gradient = SweepGradient(
      center: Alignment.center,
      startAngle: -pi / 4,
      endAngle: sweepAngle,
      colors: [colorScheme.primary, colorScheme.primary, colorScheme.secondary],
      stops: const [
        0.0,
        0.158, // Corrisponde allo stop a 0.0 radianti (inizio dell'arco effettivo)
        1.0,
      ],
    );

    final progressPaint = Paint()
      ..shader = gradient.createShader(localRect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(localRect, 0.0, progressSweep, false, progressPaint);

    // Disegna il Thumb (il cerchio draggabile) solo se interattivo
    if (hasThumb) {
      final thumbCenter = Offset(
        radius * cos(progressSweep),
        radius * sin(progressSweep),
      );

      final thumbPaint = Paint()..color = colorScheme.onSurface;
      final thumbStrokePaint = Paint()
        ..color = colorScheme.secondary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;

      canvas.drawCircle(thumbCenter, 12, thumbPaint);
      canvas.drawCircle(thumbCenter, 12, thumbStrokePaint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) {
    return oldDelegate.value != value;
  }
}
