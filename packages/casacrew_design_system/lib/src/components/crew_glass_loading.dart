import 'package:flutter/material.dart';

import '../atomic/crew_text.dart';
import '../particles/crew_glass.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_radius.dart';

/// Compact glass-styled loading pill (spinner + optional status message).
class CrewGlassLoading extends StatelessWidget {
  final String? message;

  const CrewGlassLoading({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewGlass(
      level: CrewGlassLevel.panel,
      borderRadius: CasacrewRadius.brPill,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(crew.link),
              backgroundColor: scheme.outlineVariant,
            ),
          ),
          if (message != null) ...[
            const SizedBox(width: 10),
            CrewText.bodySmall(message!, color: crew.textSecondary),
          ],
        ],
      ),
    );
  }
}
