import 'package:flutter/material.dart';

class CasacrewSecondaryButton extends StatelessWidget {
  final Widget? icon;
  final String label;
  final VoidCallback? onPressed;
  final EdgeInsets? padding;
  final double? width;

  const CasacrewSecondaryButton({
    super.key,
    this.icon,
    required this.label,
    this.onPressed,
    this.padding,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    // Secondary style: Outlined with primary color
    final colorScheme = Theme.of(context).colorScheme;
    final style = OutlinedButton.styleFrom(
      padding: padding ?? const EdgeInsets.symmetric(vertical: 16),
      side: BorderSide(color: colorScheme.primary, width: 2),
      foregroundColor: colorScheme.primary,
      backgroundColor: Colors.transparent,
      minimumSize: Size(width ?? 0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

    if (icon != null) {
      return OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon!,
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        style: style,
      );
    }

    return OutlinedButton(
      onPressed: onPressed,
      style: style,
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
