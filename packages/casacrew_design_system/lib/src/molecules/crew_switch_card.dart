import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../particles/crew_glass.dart';
import '../particles/crew_switch_row.dart';
import '../tokens/casacrew_spacing.dart';

/// Glass card with a [CrewSwitchRow] and an explanation of the option.
class CrewSwitchCard extends StatelessWidget {
  final String label;
  final String description;
  final bool value;
  final ValueChanged<bool>? onChanged;

  const CrewSwitchCard({
    super.key,
    required this.label,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CrewGlass(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          CrewSwitchRow(label: label, value: value, onChanged: onChanged),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewText.bodySmall(description),
        ],
      ),
    );
  }
}
