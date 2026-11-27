import 'package:flutter/material.dart';

/// Icon color role within the MD3 color scheme.
enum CasacrewIconColor {
  /// Default — [ColorScheme.onSurface].
  onSurface,

  /// Lower emphasis — [ColorScheme.onSurfaceVariant].
  onSurfaceVariant,

  /// Brand accent — [ColorScheme.primary].
  primary,

  /// On primary container — [ColorScheme.onPrimaryContainer].
  onPrimaryContainer,

  /// Error — [ColorScheme.error].
  error,
}

/// Atom — a themed icon that resolves its color from the MD3 [ColorScheme].
///
/// Usage:
/// ```dart
/// CasacrewIcon(Icons.home)
/// CasacrewIcon(Icons.close, color: CasacrewIconColor.onSurfaceVariant, size: 20)
/// CasacrewIcon(Icons.error, color: CasacrewIconColor.error)
/// ```
class CasacrewIcon extends StatelessWidget {
  final IconData icon;
  final double size;
  final CasacrewIconColor? colorRole;

  /// Override resolved color entirely. Prefer [colorRole] for theme compliance.
  final Color? rawColor;

  const CasacrewIcon(
    this.icon, {
    super.key,
    this.size = 24,
    this.colorRole,
    this.rawColor,
  });

  Color? _color(ColorScheme cs) {
    if (rawColor != null) return rawColor;
    if (colorRole == null) return null;
    return switch (colorRole!) {
      CasacrewIconColor.onSurface => cs.onSurface,
      CasacrewIconColor.onSurfaceVariant => cs.onSurfaceVariant,
      CasacrewIconColor.primary => cs.primary,
      CasacrewIconColor.onPrimaryContainer => cs.onPrimaryContainer,
      CasacrewIconColor.error => cs.error,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: size, color: _color(Theme.of(context).colorScheme));
  }
}
