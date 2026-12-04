import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../../uimodel/recent_ui_models.dart';
import '../sections/recent_agenda_section.dart';
import '../sections/recent_guide_section.dart';
import '../sections/recent_header_section.dart';
import '../sections/recent_materials_section.dart';
import '../sections/recent_team_section.dart';
import '../sections/recent_works_section.dart';

/// Shared viewport and section composition for both responsive layouts.
class RecentContent extends StatelessWidget {
  const RecentContent({
    super.key,
    required this.data,
    required this.onIntent,
    required this.bottomInset,
    required this.worksGridBuilder,
    this.isWide = false,
  });

  final RecentData data;
  final void Function(RecentIntent intent) onIntent;
  final double bottomInset;
  final RecentWorksGridBuilder worksGridBuilder;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    void openNewWork() => _showNewWorkChooser(context, onIntent);

    final sectionHeader = Padding(
      padding: const EdgeInsets.only(
        top: CasacrewSpacing.kCasacrewSpacingXL,
        bottom: CasacrewSpacing.kCasacrewSpacingM,
      ),
      child: Row(
        children: [
          Expanded(child: CrewText.titleLarge(l10n.recentWorkSection)),
          CrewButton(
            label: l10n.recentShowAll,
            style: CrewButtonStyle.text,
            onPressed: () => onIntent(const RecentShowAllDraftsRequested()),
          ),
        ],
      ),
    );

    return RefreshIndicator(
      onRefresh: () async => onIntent(const RecentRefreshRequested()),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          bottomInset,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: CrewBreakpoints.contentMaxWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RecentHeaderSection(onNewWork: openNewWork, isWide: isWide),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                RecentAgendaSection(
                  agenda: data.agenda,
                  onIntent: onIntent,
                  isWide: isWide,
                ),
                sectionHeader,
                RecentWorksSection(
                  data: data,
                  onIntent: onIntent,
                  gridBuilder: worksGridBuilder,
                  wide: isWide,
                ),
                RecentTeamSection(
                  team: data.team,
                  onIntent: onIntent,
                  isWide: isWide,
                ),
                RecentMaterialsSection(
                  materials: data.materials,
                  onIntent: onIntent,
                ),
                RecentGuideSection(onIntent: onIntent, isWide: isWide),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _showNewWorkChooser(
  BuildContext context,
  void Function(RecentIntent intent) onIntent,
) {
  Widget content(BuildContext ctx) => _NewWorkChooser(
    onPickKind: (kind) {
      Navigator.of(ctx).pop();
      onIntent(RecentNewWorkRequested(kind: kind));
    },
    onPickTeamActivity: () {
      Navigator.of(ctx).pop();
      onIntent(const RecentNewTeamActivityRequested());
    },
  );
  if (MediaQuery.sizeOf(context).width < CrewBreakpoints.compactMax) {
    return showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      builder: content,
    );
  }
  return showDialog<void>(
    context: context,
    builder: (ctx) => Dialog(
      backgroundColor: CrewPalette.transparent,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: CrewBreakpoints.dialogWidth,
        ),
        child: content(ctx),
      ),
    ),
  );
}

class _NewWorkChooser extends StatelessWidget {
  const _NewWorkChooser({
    required this.onPickKind,
    required this.onPickTeamActivity,
  });

  final ValueChanged<DraftKind> onPickKind;
  final VoidCallback onPickTeamActivity;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CrewText.titleMedium(l10n.recentNewWorkModalTitle),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
            CrewText.bodySmall(l10n.recentNewWorkModalSubtitle),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            for (final kind in DraftKind.values) ...[
              if (kind != DraftKind.values.first)
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
              CrewListRow(
                leading: Icon(kind.newWorkIcon),
                title: kind.newWorkLabel.asText(context),
                onTap: () => onPickKind(kind),
              ),
            ],
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewListRow(
              leading: const Icon(Icons.group_outlined),
              title: l10n.recentNewWorkTeamActivity,
              onTap: onPickTeamActivity,
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewButton(
              label: l10n.studioDownloadCancel,
              style: CrewButtonStyle.text,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
