import 'dart:async';

import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/post_event.dart';
import '../../uimodel/post_state.dart';
import '../sections/post_preview_section.dart';
import '../sections/post_signature_section.dart';
import '../sections/post_template_section.dart';
import '../sections/post_topic_section.dart';

typedef PostLayoutBuilder = Widget Function(
  Widget header,
  List<Widget> editor,
  Widget preview,
);

class PostContent extends StatelessWidget {
  const PostContent({
    super.key,
    required this.data,
    required this.onIntent,
    required this.bottomInset,
    required this.layoutBuilder,
  });

  final PostData data;
  final void Function(PostIntent intent) onIntent;
  final double bottomInset;
  final PostLayoutBuilder layoutBuilder;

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

    final child = layoutBuilder(_buildHeader(l10n), editor, preview);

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
          bottomInset,
        ),
        child: child,
      ),
    );
  }
}
