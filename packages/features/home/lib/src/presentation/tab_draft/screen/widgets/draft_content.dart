import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/draft_event.dart';
import '../../uimodel/draft_state.dart';
import '../../uimodel/draft_ui_models.dart';
import '../sections/draft_connections_section.dart';
import '../sections/draft_list_section.dart';

typedef DraftLayoutBuilder = List<Widget> Function(
  Widget header,
  Widget connections,
  Widget draftList,
);

class DraftContent extends StatelessWidget {
  const DraftContent({
    super.key,
    required this.data,
    required this.isGrid,
    required this.layoutBuilder,
    required this.onIntent,
  });

  static const double desktopConnectionsWidth = 360;

  final DraftData data;
  final bool isGrid;
  final DraftLayoutBuilder layoutBuilder;
  final void Function(DraftIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final filteredDrafts = data.filteredDrafts;
    final uiDrafts = [
      for (final draft in filteredDrafts) draft.toUiModel(l10n),
    ];

    final header = CrewHomeHeader(
      eyebrow: l10n.bozzeEyebrow,
      title: l10n.bozzeHeading,
      subtitle: l10n.bozzeSubtitle,
    );
    final connections = DraftConnectionsSection(accounts: data.accounts);
    final crew = context.crewColors;
    final draftList = DraftListSection(
      status: data.status,
      drafts: uiDrafts,
      isGrid: isGrid,
      filterBar: CrewFilterChips<DraftKindFilter>(
        options: [
          CrewOptionItem(
            value: DraftKindFilter.all,
            label: l10n.bozzeFilterAll,
          ),
          CrewOptionItem(
            value: DraftKindFilter.property,
            label: l10n.bozzeFilterProperty,
          ),
          CrewOptionItem(
            value: DraftKindFilter.topic,
            label: l10n.bozzeFilterTopic,
          ),
        ],
        selected: {data.filter},
        onToggle: (filter) => onIntent(DraftFilterChanged(filter)),
      ),
      filteredEmpty: switch (data.filter) {
        DraftKindFilter.all => null,
        DraftKindFilter.property => CrewEmptyState(
          icon: Icons.home_work_outlined,
          title: l10n.bozzeEmptyPropertyTitle,
          message: l10n.bozzeEmptyPropertyMessage,
        ),
        DraftKindFilter.topic => CrewEmptyState(
          icon: Icons.article_outlined,
          title: l10n.bozzeEmptyTopicTitle,
          message: l10n.bozzeEmptyTopicMessage,
        ),
      },
      onCreateGraphic: () => onIntent(const DraftCreateGraphicRequested()),
      onRetry: () => onIntent(const DraftRefreshRequested()),
      onDraftTap: (index) =>
          onIntent(DraftEditRequested(filteredDrafts[index])),
      actionsBuilder: (_) => [
        Icon(Icons.chevron_right, color: crew.textSecondary),
      ],
    );

    return RefreshIndicator(
      onRefresh: () async => onIntent(const DraftRefreshRequested()),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingXXL * 2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: layoutBuilder(header, connections, draftList),
        ),
      ),
    );
  }
}
