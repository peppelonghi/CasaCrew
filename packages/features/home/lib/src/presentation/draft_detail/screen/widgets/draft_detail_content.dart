import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/draft_detail_event.dart';
import '../../uimodel/draft_detail_state.dart';

typedef DraftDetailLayoutBuilder = Widget Function(
  Widget header,
  Widget previewCard,
  List<Widget> details,
);

class DraftDetailContent extends StatefulWidget {
  const DraftDetailContent({
    super.key,
    required this.data,
    required this.layoutBuilder,
    required this.onIntent,
  });

  final DraftDetailData data;
  final DraftDetailLayoutBuilder layoutBuilder;
  final void Function(DraftDetailIntent intent) onIntent;

  @override
  State<DraftDetailContent> createState() => _DraftDetailContentState();
}

class _DraftDetailContentState extends State<DraftDetailContent> {
  late final TextEditingController _captionController = TextEditingController(
    text: widget.data.caption,
  );

  @override
  void didUpdateWidget(covariant DraftDetailContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_captionController.text != widget.data.caption) {
      _captionController.text = widget.data.caption;
    }
  }

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final data = widget.data;
    const gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingM);

    final header = _buildHeader(l10n, data);
    final previewCard = _buildPreviewCard(l10n, data);
    final details = [
      _buildChannelsCard(l10n, data),
      gap,
      _buildCaptionCard(l10n, data),
      gap,
      _buildActionsCard(l10n, data),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: widget.layoutBuilder(header, previewCard, details),
    );
  }

  Widget _buildHeader(HomeLocalizations l10n, DraftDetailData data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CrewText.labelMedium(data.headerEyebrow(l10n)),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
        CrewText.headlineMedium(l10n.studioSocialTitle),
      ],
    );
  }

  Widget _buildPreviewCard(HomeLocalizations l10n, DraftDetailData data) {
    final previewImage = data.previewImage;
    final aspectRatio = data.previewAspectRatio;

    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (previewImage != null) ...[
            ClipRRect(
              borderRadius: CasacrewRadius.brField,
              child: AspectRatio(
                aspectRatio: aspectRatio,
                child: Image(image: previewImage, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          ],
          CrewText.bodySmall(l10n.draftDetailCopyNote),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewButton(
            label: l10n.draftDetailDownload,
            icon: Icons.download_outlined,
            style: CrewButtonStyle.secondary,
            expand: true,
            enabled: data.canDownload,
            onPressed: data.canDownload
                ? () => widget.onIntent(const DraftDetailDownloadRequested())
                : null,
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewButton(
            label: data.draft?.kind == DraftKind.topic
                ? l10n.draftDetailEditTopic
                : l10n.draftDetailEditGraphic,
            icon: Icons.edit_outlined,
            style: CrewButtonStyle.secondary,
            expand: true,
            onPressed: () =>
                widget.onIntent(const DraftDetailEditGraphicRequested()),
          ),
        ],
      ),
    );
  }

  Widget _buildChannelsCard(HomeLocalizations l10n, DraftDetailData data) {
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrewText.titleMedium(l10n.draftDetailStep1),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewSwitchRow(
            label: l10n.studioSocialInstagram,
            value: data.isInstagramSelected,
            onChanged: (_) => widget.onIntent(data.toggleInstagramIntent),
          ),
          CrewSwitchRow(
            label: l10n.studioSocialFacebook,
            value: data.isFacebookSelected,
            onChanged: (_) => widget.onIntent(data.toggleFacebookIntent),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewSelectField<int>(
            label: l10n.studioSocialPublishTypeLabel,
            value: data.selectedPlacementIndex,
            items: [
              for (final (index, label) in data.placementLabels(l10n).indexed)
                DropdownMenuItem(value: index, child: Text(label)),
            ],
            onChanged: (v) {
              if (v != null) {
                widget.onIntent(data.placementIntentAt(v));
              }
            },
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewText.bodySmall(l10n.studioSocialChannelHint),
          if (data.showStoryWarning) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewInlineNotice(
              tone: CrewNoticeTone.warning,
              message: l10n.draftDetailStoryWarning,
            ),
          ],
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewText.bodySmall(l10n.studioSocialNoAccountWarning),
        ],
      ),
    );
  }

  Widget _buildCaptionCard(HomeLocalizations l10n, DraftDetailData data) {
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrewText.titleMedium(l10n.draftDetailStep2),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewTextArea(
            label: l10n.studioSocialCaptionLabel,
            controller: _captionController,
            helperText: l10n.studioSocialCaptionHelper(data.caption.length),
            onChanged: (v) => widget.onIntent(DraftDetailCaptionChanged(v)),
          ),
          // Solo per gli immobili: i post su un argomento hanno «Crea con
          // l'AI» in Contenuti social.
          if (data.showWriteCaption) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewButton(
              label: l10n.postWriteWithAi,
              icon: Icons.auto_awesome,
              style: CrewButtonStyle.secondary,
              expand: true,
              loading: data.isWritingCaption,
              enabled: data.canWriteCaption,
              onPressed: () =>
                  widget.onIntent(const DraftDetailWriteCaptionOpened()),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionsCard(HomeLocalizations l10n, DraftDetailData data) {
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrewText.titleMedium(l10n.draftDetailStep3),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewButton(
            label: l10n.draftDetailSave,
            style: CrewButtonStyle.primary,
            expand: true,
            enabled: data.canSave,
            onPressed: data.canSave
                ? () => widget.onIntent(const DraftDetailSaveRequested())
                : null,
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewButton(
            label: l10n.studioSocialPublishDisabled,
            style: CrewButtonStyle.secondary,
            expand: true,
            enabled: false,
            onPressed: null,
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewButton(
            label: l10n.draftDetailDelete,
            style: CrewButtonStyle.text,
            destructive: true,
            expand: true,
            onPressed: () =>
                widget.onIntent(const DraftDetailDeleteConfirmationRequested()),
          ),
        ],
      ),
    );
  }
}
