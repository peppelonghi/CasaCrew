import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../../studio_shared/graphic_l10n.dart';
import '../../../studio_shared/studio_image_kind.dart';
import '../../../studio_shared/studio_image_picker.dart';
import '../../../studio_shared/studio_photo_resolution_badge.dart';
import '../../event/post_event.dart';
import '../../uimodel/post_state.dart';

/// Prima parte di Contenuti social: argomento, titolo, testo breve e foto.
class PostTopicSection extends StatefulWidget {
  const PostTopicSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final PostData data;
  final void Function(PostIntent intent) onIntent;

  @override
  State<PostTopicSection> createState() => _PostTopicSectionState();
}

class _PostTopicSectionState extends State<PostTopicSection> {
  late final TextEditingController _titleController = TextEditingController(
    text: widget.data.title,
  );
  late final TextEditingController _bodyController = TextEditingController(
    text: widget.data.body,
  );

  @override
  void didUpdateWidget(covariant PostTopicSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncController(_titleController, widget.data.title);
    _syncController(_bodyController, widget.data.body);
  }

  void _syncController(TextEditingController controller, String value) {
    if (controller.text != value) {
      controller.text = value;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _pickCoverPhoto() async {
    final ref = await pickValidatedStudioImage(
      context,
      kind: StudioImageKind.propertyPhoto,
    );
    if (ref == null || !mounted) return;
    widget.onIntent(PostCoverPhotoSelected(ref));
  }

  String? _titleError(HomeLocalizations l10n) {
    if (widget.data.issues.contains(DraftIssue.titleTooLong)) {
      return DraftIssue.titleTooLong.label(l10n);
    }
    return null;
  }

  String? _bodyError(HomeLocalizations l10n) {
    if (widget.data.issues.contains(DraftIssue.bodyTooLong)) {
      return DraftIssue.bodyTooLong.label(l10n);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CrewGlass(
          borderRadius: CasacrewRadius.brPanel,
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              CrewText.labelMedium(l10n.studioTopicEyebrow),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
              CrewFilterChips<DraftTopic>(
                options: [
                  for (final topic in DraftTopic.values)
                    CrewOptionItem(value: topic, label: topic.label(l10n)),
                ],
                selected: {widget.data.topic},
                onToggle: (topic) =>
                    widget.onIntent(PostTopicChanged(topic: topic)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewTextField(
                label: l10n.studioTopicTitleLabel,
                controller: _titleController,
                hintText: l10n.studioTopicTitleHint,
                helperText: l10n.studioTopicTitleHelper,
                errorText: _titleError(l10n),
                onChanged: (v) =>
                    widget.onIntent(PostTopicChanged(title: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewTextArea(
                label: l10n.studioTopicBodyLabel,
                controller: _bodyController,
                hintText: l10n.studioTopicBodyHint,
                helperText: l10n.studioTopicBodyHelper,
                errorText: _bodyError(l10n),
                onChanged: (v) =>
                    widget.onIntent(PostTopicChanged(body: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              // Titolo, testo e didascalia scritti dall'AI per l'argomento
              // scelto sopra (come «Usa come didascalia» nel Team).
              CrewButton(
                label: l10n.postWriteWithAi,
                icon: Icons.auto_awesome,
                style: CrewButtonStyle.secondary,
                expand: true,
                loading: widget.data.isWritingWithAi,
                onPressed: () =>
                    widget.onIntent(const PostWriteWithAiOpened()),
              ),
            ],
          ),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewGlass(
          borderRadius: CasacrewRadius.brPanel,
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              CrewText.labelMedium(l10n.studioTopicPhotoEyebrow),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
              CrewUploadTile(
                title: l10n.studioTopicUploadTitle,
                helperText: l10n.studioUploadHint,
                onTap: _pickCoverPhoto,
              ),
              if (widget.data.coverImageUrl case final coverUrl?) ...[
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                GraphicImageThumbnail(
                  ref: coverUrl,
                  height: CrewBreakpoints.photoPreviewHeight,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                StudioPhotoResolutionBadge(
                  imageRef: coverUrl,
                  format: widget.data.graphicFormat,
                ),
                Center(
                  child: CrewButton(
                    label: l10n.postRemovePhoto,
                    style: CrewButtonStyle.text,
                    onPressed: () =>
                        widget.onIntent(const PostCoverPhotoRemoved()),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
