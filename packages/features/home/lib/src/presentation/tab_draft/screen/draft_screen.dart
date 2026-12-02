import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';
import '../event/draft_event.dart';
import '../uimodel/draft_state.dart';
import '../uimodel/draft_ui_models.dart';
import '../viewmodel/draft_viewmodel.dart';
import 'sections/draft_connections_section.dart';
import 'sections/draft_list_section.dart';

class DraftScreen
    extends BaseScreen<DraftViewModel, UiState<DraftData>, DraftIntent> {
  DraftScreen({
    super.key,
    required DraftViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         screenPadding: EdgeInsets.zero,
         backgroundBuilder: (_, child) => child,
         onEvent: (context, event) => _handleEvent(context, event, viewModel),
         compactBuilder: (_, state, vm, _) =>
             _buildBody(state, vm, isWide: false),
         mediumBuilder: (_, state, vm, _) =>
             _buildBody(state, vm, isWide: false),
         expandedBuilder: (_, state, vm, _) =>
             _buildBody(state, vm, isWide: true),
       );

  static void _handleEvent(
    BuildContext context,
    UiEvent event,
    DraftViewModel viewModel,
  ) {
    if (event is! DraftEffect) return;
    switch (event) {
      case ConfirmDeleteDraftEffect(:final id):
        final l10n = HomeLocalizations.of(context)!;
        showDialog<void>(
          context: context,
          builder: (dialogContext) => CrewDialog(
            title: l10n.draftDeleteTitle,
            message: l10n.draftDeleteMessage,
            cancelLabel: l10n.draftDeleteCancel,
            confirmLabel: l10n.draftDeleteConfirm,
            destructive: true,
            onCancel: () => Navigator.of(dialogContext).pop(),
            onConfirm: () {
              Navigator.of(dialogContext).pop();
              viewModel.dispatch(DraftDeleteRequested(id));
            },
          ),
        );
    }
  }

  static Widget _buildBody(
    UiState<DraftData> state,
    DraftViewModel vm, {
    required bool isWide,
  }) {
    final data = state.data;
    if (data == null) return const SizedBox.shrink();
    return _DraftContent(
      data: data,
      isWide: isWide,
      onIntent: vm.dispatch,
    );
  }
}

class _DraftContent extends StatelessWidget {
  const _DraftContent({
    required this.data,
    required this.isWide,
    required this.onIntent,
  });

  static const double _desktopConnectionsWidth = 360;

  final DraftData data;
  final bool isWide;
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
      isGrid: isWide,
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
          children: isWide
              ? [
                  header,
                  const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: draftList),
                      const SizedBox(width: CasacrewSpacing.kCasacrewSpacingL),
                      SizedBox(
                        width: _desktopConnectionsWidth,
                        child: connections,
                      ),
                    ],
                  ),
                ]
              : [
                  header,
                  const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                  connections,
                  const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                  draftList,
                ],
        ),
      ),
    );
  }
}
