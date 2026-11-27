import 'package:flutter/material.dart';

/// Atom — a horizontal divider using [ColorScheme.outlineVariant].
///
/// [indent] adds 16dp leading/trailing inset (use inside list items).
///
/// Usage:
/// ```dart
/// const CasacrewDivider()
/// const CasacrewDivider(indent: true)
/// ```
class CasacrewDivider extends StatelessWidget {
  final bool indent;

  const CasacrewDivider({super.key, this.indent = false});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: Theme.of(context).colorScheme.outlineVariant,
      height: 1,
      thickness: 1,
      indent: indent ? 16 : 0,
      endIndent: indent ? 16 : 0,
    );
  }
}

/// Atom — a vertical divider using [ColorScheme.outlineVariant].
class CasacrewVerticalDivider extends StatelessWidget {
  const CasacrewVerticalDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return VerticalDivider(
      color: Theme.of(context).colorScheme.outlineVariant,
      width: 1,
      thickness: 1,
    );
  }
}
