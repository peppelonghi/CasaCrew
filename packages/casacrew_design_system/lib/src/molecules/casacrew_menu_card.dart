import 'package:flutter/material.dart';
import '../../casacrew_design_system.dart';

class CasacrewMenuCard extends StatelessWidget {
  final IconData icon;
  final TextUiModel title;
  final TextUiModel? description;
  final VoidCallback onTap;

  const CasacrewMenuCard({
    super.key,
    required this.icon,
    required this.title,
    this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: CasacrewSpacing.kCasacrewSpacingM,
      ),
      child: CasacrewCard(
        variant: CasacrewCardVariant.elevated,
        elevation: CasacrewElevation.kCasacrewElevationCard,
        padding: EdgeInsets.zero,
        content: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
            child: Row(
              children: [
                Icon(icon, color: colorScheme.primary, size: 24),
                const SizedBox(width: CasacrewSpacing.kCasacrewSpacingL),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CasacrewText(
                        title,
                        role: CasacrewTextRole.body,
                        size: CasacrewTextSize.medium,
                        color: colorScheme.onSurface,
                      ),
                      if (description != null) ...[
                        const SizedBox(
                          height: CasacrewSpacing.kCasacrewSpacingXS,
                        ),
                        CasacrewText(
                          description!,
                          role: CasacrewTextRole.body,
                          size: CasacrewTextSize.small,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ],
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: colorScheme.onSurfaceVariant,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
