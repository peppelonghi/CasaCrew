import 'dart:async';

import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../studio_shared/replace_work_dialog.dart';
import '../../studio_shared/studio_social_post_sheet.dart';
import '../event/post_event.dart';
import '../uimodel/post_l10n.dart';
import '../uimodel/post_state.dart';
import '../viewmodel/post_viewmodel.dart';
import 'post_graphic_spec.dart';
import 'sections/post_preview_section.dart';
import 'sections/post_signature_section.dart';
import 'sections/post_template_section.dart';
import 'sections/post_topic_section.dart';

/// Tab Contenuti social.
class PostScreen
    extends BaseScreen<PostViewModel, UiState<PostData>, PostIntent> {
  PostScreen({super.key, required PostViewModel viewModel})
    : super(
        viewModel: viewModel,
        screenPadding: EdgeInsets.zero,
        backgroundBuilder: (_, child) => child,
        onEvent: (context, event) => _handleEvent(context, event, viewModel),
        compactBuilder: (_, state, vm, _) => _buildBody(state, vm, isWide: false),
        mediumBuilder: (_, state, vm, _) => _buildBody(state, vm, isWide: false),
        expandedBuilder: (_, state, vm, _) => _buildBody(state, vm, isWide: true),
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
      case ShowPostComposerEffect():
        final spec = postGraphicSpec(data, l10n: l10n);
        showStudioSocialPostComposer(
          context,
          spec: spec,
          initialCaption: data.socialCaption(l10n),
          onSaveDraft: ({
            required caption,
            required channels,
            required placement,
          }) => viewModel.dispatch(
            PostSaveDraftRequested(
              caption: caption,
              channels: channels,
              placement: placement,
              copy: spec?.copy,
            ),
          ),
        );
      case CopyPostCaptionEffect():
        Clipboard.setData(ClipboardData(text: data.socialCaption(l10n)));
      case ConfirmReplacePostEffect(:final draft):
        showReplaceWorkDialog(
          context,
          opening: draft != null,
          onConfirm: () => viewModel.dispatch(PostOpenConfirmed(draft)),
        );
    }
  }

  static Widget _buildBody(
    UiState<PostData> state,
    PostViewModel vm, {
    required bool isWide,
  }) {
    final data = state.data;
    if (data == null) return const SizedBox.shrink();
    return _PostContent(data: data, onIntent: vm.dispatch, isWide: isWide);
  }
}

class _PostContent extends StatelessWidget {
  const _PostContent({
    required this.data,
    required this.onIntent,
    required this.isWide,
  });

  final PostData data;
  final void Function(PostIntent intent) onIntent;
  final bool isWide;

  Widget _buildHeader(HomeLocalizations l10n) => CrewHomeHeader(
    eyebrow: l10n.postEyebrow,
    title: l10n.studioHeading,
    subtitle: l10n.studioSubtitleTopic,
    trailing: const CrewStatusChip(
      label: 'Platinum',
      tone: CrewStatusTone.neutral,
      showDot: false,
    ),
  );

  Widget _buildSegmented(HomeLocalizations l10n) =>
      CrewSegmentedControl<PostSection>(
        selected: data.selectedSection,
        onChanged: (section) => onIntent(PostSectionChanged(section)),
        options: [
          CrewOptionItem(
            value: PostSection.template,
            label: l10n.studioSegTemplate,
          ),
          CrewOptionItem(
            value: PostSection.signature,
            label: l10n.studioSegSignature,
          ),
        ],
      );

  Widget _buildSectionBody() => switch (data.selectedSection) {
    PostSection.template => PostTemplateSection(data: data, onIntent: onIntent),
    PostSection.signature => PostSignatureSection(
      data: data,
      onIntent: onIntent,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    const gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingM);
    final editor = [
      PostTopicSection(data: data, onIntent: onIntent),
      gap,
      _buildSegmented(l10n),
      gap,
      _buildSectionBody(),
    ];
    final preview = PostPreviewSection(data: data, onIntent: onIntent);

    final child = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildHeader(l10n),
        gap,
        if (isWide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: editor,
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
              Expanded(flex: 2, child: preview),
            ],
          )
        else ...[
          ...editor,
          gap,
          preview,
        ],
      ],
    );

    return RefreshIndicator(
      onRefresh: () {
        final completer = Completer<void>();
        onIntent(PostRefreshRequested(completer: completer));
        return completer.future;
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          isWide
              ? CasacrewSpacing.kCasacrewSpacingL
              : CasacrewSpacing.kCasacrewSpacingXXL * 2,
        ),
        child: child,
      ),
    );
  }
}
