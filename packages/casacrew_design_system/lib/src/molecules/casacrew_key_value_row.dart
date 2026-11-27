import 'package:flutter/material.dart';
import '../../casacrew_design_system.dart';

class CasacrewKeyValueRow extends StatelessWidget {
  final TextUiModel label;
  final TextUiModel value;

  const CasacrewKeyValueRow({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: CasacrewSpacing.kCasacrewSpacingXS,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CasacrewText(
            label,
            role: CasacrewTextRole.body,
            size: CasacrewTextSize.small,
            color: colorScheme.onSurfaceVariant,
          ),
          CasacrewText(
            value,
            role: CasacrewTextRole.label,
            size: CasacrewTextSize.small,
            color: colorScheme.onSurface,
          ),
        ],
      ),
    );
  }
}
