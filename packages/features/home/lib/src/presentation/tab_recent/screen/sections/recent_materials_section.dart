import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';

/// "Materiali del team": recent guided activities produced by the team.
/// Hidden when empty.
class RecentMaterialsSection extends StatelessWidget {
  const RecentMaterialsSection({
    super.key,
    required this.materials,
    required this.onIntent,
  });

  final RecentMaterialsState materials;
  final void Function(RecentIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;

    if (materials.status != RecentSectionStatus.loaded ||
        materials.items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: CasacrewSpacing.kCasacrewSpacingXL,
            bottom: CasacrewSpacing.kCasacrewSpacingM,
          ),
          child: Row(
            children: [
              Expanded(child: CrewText.titleLarge(l10n.recentMaterialsSection)),
              CrewButton(
                label: l10n.recentMaterialsShowAll,
                style: CrewButtonStyle.text,
                onPressed: () =>
                    onIntent(const RecentShowAllMaterialsRequested()),
              ),
            ],
          ),
        ),
        CrewListPanel(
          children: [
            for (final item in materials.items)
              CrewListRow(
                leading: const Icon(Icons.folder_outlined),
                title: item.title,
                subtitle: item.subtitle,
                showChevron: false,
                onTap: () => onIntent(RecentMaterialSelected(item.id)),
              ),
          ],
        ),
      ],
    );
  }
}
