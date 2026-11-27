import 'package:flutter/material.dart';

/// A standard background component for Casacrew screens.
/// It automatically adapts to the current theme (Light/Dark) using a clean,
/// flat surface color to provide a premium and minimal layout base.
class CasacrewBackground extends StatelessWidget {
  final Widget child;
  final String? backgroundImage;
  final String? backgroundImagePackage;

  const CasacrewBackground({
    super.key,
    required this.child,
    this.backgroundImage,
    this.backgroundImagePackage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: theme.colorScheme.surface,
      child: Stack(
        children: [
          if (backgroundImage != null)
            Positioned.fill(
              child: Image.asset(
                backgroundImage!,
                package: backgroundImagePackage,
                fit: BoxFit.cover,
              ),
            ),
          if (backgroundImage != null)
            Positioned.fill(
              child: Container(
                color: theme.brightness == Brightness.light
                    ? Colors.black.withValues(
                        alpha: 0.05,
                      ) // Very soft dark tint to ground elements
                    : Colors.black.withValues(
                        alpha: 0.4,
                      ), // Darker overlay for dark mode
              ),
            ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}
