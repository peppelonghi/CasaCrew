import 'package:flutter/material.dart';

import '../tokens/casacrew_spacing.dart';

/// Logo provvisorio: iniziali del nome dell'app in un riquadro con il colore
/// primario, seguite dal nome. Non usa asset: sostituiscilo con il logo vero.
class CasacrewLogo extends StatelessWidget {
  final double size;
  final Color? color;

  const CasacrewLogo({
    super.key,
    this.size = 56,
    this.color,
  });

  static const _name = 'Casacrew';

  /// Rapporti rispetto a [size]: angoli del riquadro e corpo delle iniziali.
  static const _cornerRatio = 0.25;
  static const _initialsRatio = 0.4;

  String get _initials => _name
      .split(' ')
      .where((word) => word.isNotEmpty)
      .take(2)
      .map((word) => word[0].toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final resolvedColor = color ?? colorScheme.onSurface;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(size * _cornerRatio),
          ),
          child: Text(
            _initials,
            style: theme.textTheme.titleLarge?.copyWith(
              color: colorScheme.onPrimary,
              fontSize: size * _initialsRatio,
              fontWeight: FontWeight.w700,
              height: 1,
            ),
          ),
        ),
        const SizedBox(
          width: CasacrewSpacing.kCasacrewSpacingS,
        ),
        Text(
          _name,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: resolvedColor,
            height: 1.1,
          ),
        ),
      ],
    );
  }
}
