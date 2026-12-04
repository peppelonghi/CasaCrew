import 'package:flutter/material.dart';

import '../tokens/casacrew_spacing.dart';

/// Logo di Casa Crew (il palloncino della vecchia app) seguito dal nome.
class CasacrewLogo extends StatelessWidget {
  final double size;
  final Color? color;

  const CasacrewLogo({
    super.key,
    this.size = 56,
    this.color,
  });

  /// Logo size on the splash screen.
  static const double splashSize = 140;

  static const _name = 'Casacrew';

  static const _asset = 'assets/branding/casacrew_logo.png';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resolvedColor = color ?? theme.colorScheme.onSurface;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          _asset,
          package: 'casacrew_design_system',
          width: size,
          height: size,
          fit: BoxFit.contain,
          excludeFromSemantics: true,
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
