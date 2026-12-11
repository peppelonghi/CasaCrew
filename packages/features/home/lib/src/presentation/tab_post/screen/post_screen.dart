import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../studio_shared/ai_write_dialog.dart';
import '../../studio_shared/replace_work_dialog.dart';
import '../event/post_event.dart';
import '../uimodel/post_l10n.dart';
import '../uimodel/post_state.dart';
import '../viewmodel/post_viewmodel.dart';
import 'layouts/post_compact_layout.dart';
import 'layouts/post_expanded_layout.dart';

/// Tab Contenuti social.
class PostScreen
    extends BaseScreen<PostViewModel, UiState<PostData>, PostIntent> {
  PostScreen({super.key, required PostViewModel viewModel})
    : super(
        viewModel: viewModel,
        screenPadding: EdgeInsets.zero,
        backgroundBuilder: (_, child) => child,
        onEvent: (context, event) => _handleEvent(context, event, viewModel),
        compactBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : PostCompactLayout(data: state.data!, onIntent: vm.dispatch),
        expandedBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : PostExpandedLayout(data: state.data!, onIntent: vm.dispatch),
      );

  static void _handleEvent(
    BuildContext context,
    UiEvent event,
    PostViewModel viewModel,
  ) {
    if (event is! PostEffect) return;
    final l10n = HomeLocalizations.of(context)!;
    final data = viewModel.state.data ?? const PostData();
    switch (event) {
      case CopyPostCaptionEffect():
        Clipboard.setData(ClipboardData(text: data.socialCaption(l10n)));
      case ShowWriteWithAiEffect(:final tone, :final replacesTexts):
        showAiWriteDialog(
          context,
          tone: tone,
          replaceWarning: replacesTexts ? l10n.postAiReplaceWarning : null,
        ).then((answer) {
          if (answer case (final brief, final chosenTone)) {
            viewModel.dispatch(PostWriteWithAiRequested(brief, chosenTone));
          }
        });
      case ConfirmReplacePostEffect(:final draft):
        showReplaceWorkDialog(
          context,
          opening: draft != null,
          onConfirm: () => viewModel.dispatch(PostOpenConfirmed(draft)),
        );
    }
  }
}
