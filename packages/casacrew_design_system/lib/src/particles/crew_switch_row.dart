import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_radius.dart';
import '../tokens/casacrew_spacing.dart';

/// Labelled switch. The whole row is tappable and read as a single control.
class CrewSwitchRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool>? onChanged;

  const CrewSwitchRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isEnabled = onChanged != null;

    return MergeSemantics(
      child: InkWell(
        onTap: isEnabled ? () => onChanged!(!value) : null,
        borderRadius: CasacrewRadius.brField,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: CrewShape.minTouch),
          child: Row(
            children: [
              Expanded(
                child: CrewText.bodyMedium(
                  label,
                  color: isEnabled
                      ? scheme.onSurface
                      : scheme.onSurface.withValues(alpha: 0.38),
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
              Switch(
                value: value,
                onChanged: onChanged,
                activeThumbColor: scheme.onPrimary,
                activeTrackColor: scheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
