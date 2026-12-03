import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../event/draft_event.dart';
import '../uimodel/draft_state.dart';
import '../viewmodel/draft_viewmodel.dart';
import 'layouts/draft_compact_layout.dart';
import 'layouts/draft_expanded_layout.dart';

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
         compactBuilder: (_, state, vm, _) => state.data == null
             ? const SizedBox.shrink()
             : DraftCompactLayout(data: state.data!, onIntent: vm.dispatch),
         expandedBuilder: (_, state, vm, _) => state.data == null
             ? const SizedBox.shrink()
             : DraftExpandedLayout(data: state.data!, onIntent: vm.dispatch),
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
}
