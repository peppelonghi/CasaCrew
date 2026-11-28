import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Ambient backdrop with radial primary/accent glows for Casa Crew Glass screens.
class CrewBackdrop extends StatelessWidget {
  final Widget child;

  const CrewBackdrop({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: crew.backdrop,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.76, -0.88),
                    radius: 1.05,
                    colors: [
                      crew.glowPrimary,
                      crew.glowPrimary.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(-0.92, 1.0),
                    radius: 0.96,
                    colors: [
                      crew.glowAccent,
                      crew.glowAccent.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Material(
            type: MaterialType.transparency,
            child: child,
          ),
        ],
      ),
    );
  }
}
