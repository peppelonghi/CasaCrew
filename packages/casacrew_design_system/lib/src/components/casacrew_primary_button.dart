import 'package:flutter/material.dart';

class CasacrewPrimaryButton extends StatelessWidget {
  final Widget? icon;
  final String label;
  final VoidCallback? onPressed;
  final EdgeInsets? padding;
  final double? width;

  const CasacrewPrimaryButton({
    super.key,
    this.icon,
    required this.label,
    this.onPressed,
    this.padding,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final style = ElevatedButton.styleFrom(
      padding: padding ?? const EdgeInsets.symmetric(vertical: 18),
      backgroundColor: colorScheme.primary,
      foregroundColor:
          colorScheme.onPrimary, // Inherits white securely from global theme
      minimumSize: Size(width ?? 0, 56), // Enforced 56px min height
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ), // Rounded corners with radius 16
    );

    if (icon != null) {
      return ElevatedButton.icon(
        onPressed: onPressed,
        icon: icon!,
        label: Text(label),
        style: style,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: style,
      child: Text(label),
    );
  }
}
