import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../studio_shared/ai_write_dialog.dart';
import '../event/draft_detail_event.dart';
import '../uimodel/draft_detail_state.dart';
import '../viewmodel/draft_detail_viewmodel.dart';
import 'layouts/draft_detail_compact_layout.dart';
import 'layouts/draft_detail_expanded_layout.dart';

class DraftDetailScreen
    extends
        BaseScreen<
          DraftDetailViewModel,
          UiState<DraftDetailData>,
          DraftDetailIntent
        > {
  DraftDetailScreen({super.key, required DraftDetailViewModel viewModel})
    : super(
        viewModel: viewModel,
        screenPadding: EdgeInsets.zero,
        appBarBuilder: (context, _, vm) => CrewAppBar(
          leadingIcon: Icons.chevron_left,
          leadingSemanticLabel: MaterialLocalizations.of(
            context,
          ).backButtonTooltip,
          onLeadingPressed: () => vm.dispatch(const DraftDetailBackRequested()),
        ),
        onEvent: (context, event) => _handleEvent(context, event, viewModel),
        compactBuilder: (_, state, vm, _) => _buildCompact(state, vm),
        compactLandscapeBuilder: (_, state, vm, _) => _buildWide(state, vm),
        mediumBuilder: (_, state, vm, _) => _buildWide(state, vm),
        expandedBuilder: (_, state, vm, _) => _buildWide(state, vm),
      );

  static Widget _buildCompact(
    UiState<DraftDetailData> state,
    DraftDetailViewModel vm,
  ) => state.data == null || !state.data!.hasDraft
      ? const SizedBox.shrink()
      : DraftDetailCompactLayout(
          data: state.data!,
          onIntent: vm.dispatch,
        );

  static Widget _buildWide(
    UiState<DraftDetailData> state,
    DraftDetailViewModel vm,
  ) => state.data == null || !state.data!.hasDraft
      ? const SizedBox.shrink()
      : DraftDetailExpandedLayout(
          data: state.data!,
          onIntent: vm.dispatch,
        );

  static void _handleEvent(
    BuildContext context,
    UiEvent event,
    DraftDetailViewModel viewModel,
  ) {
    if (event is! DraftDetailEffect) return;
    switch (event) {
      case ShowWriteCaptionEffect(:final tone, :final replacesCaption):
        final l10n = HomeLocalizations.of(context)!;
        showAiWriteDialog(
          context,
          tone: tone,
          askBrief: false,
          replaceWarning: replacesCaption ? l10n.draftDetailCaptionAiReplace : null,
        ).then((answer) {
          if (answer case (_, final chosenTone)) {
            viewModel.dispatch(DraftDetailWriteCaptionRequested(chosenTone));
          }
        });
      case ConfirmDeleteDraftDetailEffect():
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
              viewModel.dispatch(const DraftDetailDeleteRequested());
            },
          ),
        );
    }
  }
}
