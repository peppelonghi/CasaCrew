import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_spacing.dart';

/// Labelled horizontal range slider matching the Casa Crew Glass design system.
class CrewSlider extends StatelessWidget {
  final String label;
  final String? valueLabel;
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final ValueChanged<double>? onChanged;

  const CrewSlider({
    super.key,
    required this.label,
    this.valueLabel,
    required this.value,
    this.min = 0,
    this.max = 100,
    this.divisions,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final isEnabled = onChanged != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: CrewText.bodyMedium(
                label,
                color: isEnabled
                    ? scheme.onSurface
                    : scheme.onSurface.withValues(alpha: 0.38),
              ),
            ),
            if (valueLabel != null) ...[
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              CrewText.bodySmall(
                valueLabel!,
                tabularFigures: true,
                color: crew.textSecondary,
              ),
            ],
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: scheme.primary,
            inactiveTrackColor: crew.fieldBorder,
            thumbColor: scheme.primary,
            overlayColor: scheme.primary.withValues(alpha: 0.16),
            trackHeight: 4,
          ),
          child: Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
