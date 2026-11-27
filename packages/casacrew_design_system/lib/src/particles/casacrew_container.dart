import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';

/// Which MD3 surface role to use as background.
enum CasacrewContainerVariant {
  /// [ColorScheme.surface] — default page background level.
  surface,

  /// [ColorScheme.surfaceContainerLow] — slightly elevated.
  surfaceContainerLow,

  /// [ColorScheme.surfaceContainer] — default container (nav areas, cards).
  surfaceContainer,

  /// [ColorScheme.surfaceContainerHigh] — more prominent container.
  surfaceContainerHigh,

  /// [ColorScheme.surfaceContainerHighest] — highest prominence.
  surfaceContainerHighest,

  /// [ColorScheme.primaryContainer] — brand-tinted container.
  primaryContainer,

  /// [ColorScheme.secondaryContainer] — secondary accent container.
  secondaryContainer,

  /// [ColorScheme.tertiaryContainer] — complementary accent container.
  tertiaryContainer,
}

/// Particle — a themed surface container that maps to an MD3 color role.
///
/// Wrap any group of widgets that needs a surface background with a consistent
/// border radius and padding. Optionally tappable.
///
/// Usage:
/// ```dart
/// CasacrewContainer(
///   child: Text('Hello'),
/// )
///
/// CasacrewContainer(
///   variant: CasacrewContainerVariant.primaryContainer,
///   borderRadius: BorderRadius.circular(24),
///   padding: EdgeInsets.all(20),
///   onTap: () {},
///   child: Row(children: [...]),
/// )
/// ```
class CasacrewContainer extends StatelessWidget {
  final Widget child;
  final CasacrewContainerVariant variant;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final VoidCallback? onTap;

  /// Optional explicit width. Null = wrap content.
  final double? width;

  /// Optional explicit height. Null = wrap content.
  final double? height;

  const CasacrewContainer({
    super.key,
    required this.child,
    this.variant = CasacrewContainerVariant.surfaceContainer,
    this.padding = const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
    this.borderRadius = const BorderRadius.all(
      Radius.circular(CasacrewSpacing.kCasacrewSpacingM),
    ),
    this.onTap,
    this.width,
    this.height,
  });

  Color _resolveColor(ColorScheme cs) => switch (variant) {
    CasacrewContainerVariant.surface => cs.surface,
    CasacrewContainerVariant.surfaceContainerLow => cs.surfaceContainerLow,
    CasacrewContainerVariant.surfaceContainer => cs.surfaceContainer,
    CasacrewContainerVariant.surfaceContainerHigh => cs.surfaceContainerHigh,
    CasacrewContainerVariant.surfaceContainerHighest =>
      cs.surfaceContainerHighest,
    CasacrewContainerVariant.primaryContainer => cs.primaryContainer,
    CasacrewContainerVariant.secondaryContainer => cs.secondaryContainer,
    CasacrewContainerVariant.tertiaryContainer => cs.tertiaryContainer,
  };

  @override
  Widget build(BuildContext context) {
    final color = _resolveColor(Theme.of(context).colorScheme);

    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: color,
        borderRadius: borderRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
