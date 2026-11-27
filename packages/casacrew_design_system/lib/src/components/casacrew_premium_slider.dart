import 'package:flutter/material.dart';

import '../atomic/casacrew_text.dart';
import '../base/model/text_ui_model.dart';

class CasacrewPremiumSlider extends StatelessWidget {
  final double value; // 0.0 to 100.0
  final ValueChanged<double> onChanged;
  final TextUiModel title;

  const CasacrewPremiumSlider({
    super.key,
    required this.value,
    required this.onChanged,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.onSurface.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CasacrewText(
            title,
            role: CasacrewTextRole.title,
            size: CasacrewTextSize.medium,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CasacrewText(
                PlainTextUiModel('${value.toInt()}'),
                role: CasacrewTextRole.display,
                size: CasacrewTextSize.medium,
                color: colorScheme.onSurface,
              ),
              CasacrewText(
                const PlainTextUiModel('%'),
                role: CasacrewTextRole.title,
                size: CasacrewTextSize.large,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 12,
              activeTrackColor: colorScheme.secondary,
              inactiveTrackColor: colorScheme.onSurface.withValues(alpha: 0.1),
              thumbColor: colorScheme.onSurface,
              overlayColor: colorScheme.secondary.withValues(alpha: 0.2),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 16),
            ),
            child: Slider(value: value, min: 0, max: 100, onChanged: onChanged),
          ),
        ],
      ),
    );
  }
}
