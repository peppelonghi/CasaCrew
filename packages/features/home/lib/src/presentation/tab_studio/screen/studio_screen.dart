import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../studio_shared/replace_work_dialog.dart';
import '../event/studio_event.dart';
import '../uimodel/studio_enum_l10n.dart';
import '../uimodel/studio_state.dart';
import '../viewmodel/studio_viewmodel.dart';
import 'layouts/studio_compact_layout.dart';
import 'layouts/studio_expanded_layout.dart';

class StudioScreen
    extends BaseScreen<StudioViewModel, UiState<StudioData>, StudioIntent> {
  StudioScreen({
    super.key,
    required StudioViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         screenPadding: EdgeInsets.zero,
         backgroundBuilder: (_, child) => child,
         onEvent: (context, event) => _handleEvent(context, event, viewModel),
         compactBuilder: (_, state, vm, _) => state.data == null
             ? const SizedBox.shrink()
             : StudioCompactLayout(
                 data: state.data!,
                 isLoading: state.isLoading,
                 onIntent: vm.dispatch,
               ),
         expandedBuilder: (_, state, vm, _) => state.data == null
             ? const SizedBox.shrink()
             : StudioExpandedLayout(
                 data: state.data!,
                 isLoading: state.isLoading,
                 onIntent: vm.dispatch,
               ),
       );

  static void _handleEvent(
    BuildContext context,
    UiEvent event,
    StudioViewModel viewModel,
  ) {
    if (event is! StudioEffect) return;
    switch (event) {
      case CopyPostDataToClipboardEffect():
        final l10n = HomeLocalizations.of(context)!;
        final data = viewModel.state.data ?? const StudioData();
        Clipboard.setData(ClipboardData(text: data.socialCaption(l10n)));
      case ConfirmReplaceWorkEffect(:final draft, :final importUrl):
        showReplaceWorkDialog(
          context,
          opening: draft != null || importUrl != null,
          onConfirm: () => viewModel.dispatch(
            StudioOpenConfirmed(draft, importUrl: importUrl),
          ),
        );
    }
  }
}
