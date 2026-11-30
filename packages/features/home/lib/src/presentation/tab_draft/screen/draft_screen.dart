import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';
import '../../tab_studio/uimodel/studio_enum_l10n.dart';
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
    final uiDrafts = [
      for (final draft in data.drafts) _toUiModel(draft, l10n),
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
      onCreateGraphic: () => onIntent(const DraftCreateGraphicRequested()),
      onRetry: () => onIntent(const DraftRefreshRequested()),
      actionsBuilder: (index) => [
        CrewIconButton(
          icon: Icons.edit_outlined,
          semanticLabel: l10n.tabStudio,
          onPressed: () => onIntent(DraftEditRequested(data.drafts[index])),
        ),
        CrewIconButton(
          icon: Icons.delete_outline,
          semanticLabel: l10n.draftDeleteConfirm,
          iconColor: crew.danger.fg,
          onPressed: () =>
              onIntent(DraftDeleteConfirmationRequested(data.drafts[index].id)),
        ),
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

  DraftUiModel _toUiModel(Draft draft, HomeLocalizations l10n) {
    final channelsLabel = draft.channels.isEmpty
        ? null
        : [
            if (draft.channels.contains(DraftChannel.instagram))
              l10n.studioSocialInstagram,
            if (draft.channels.contains(DraftChannel.facebook))
              l10n.studioSocialFacebook,
          ].join(' · ');
    final placementLabel = draft.placement?.label(l10n);
    final metaParts = [
      ?channelsLabel,
      ?placementLabel,
      l10n.tabBozze,
    ];
    final editedAt = draft.editedAt;
    final date = editedAt == null
        ? ''
        : '${editedAt.day.toString().padLeft(2, '0')}/'
            '${editedAt.month.toString().padLeft(2, '0')}/'
            '${editedAt.year}';
    return DraftUiModel(
      caption: draft.caption,
      meta: metaParts.join(' · '),
      date: date,
      thumbnail: _draftThumbnail(draft),
    );
  }

  ImageProvider? _draftThumbnail(Draft draft) {
    if (draft.image != null) return MemoryImage(draft.image!);
    final cover = draft.coverImageUrl;
    if (cover != null &&
        (cover.startsWith('http://') || cover.startsWith('https://'))) {
      return NetworkImage(cover);
    }
    return null;
  }
}
