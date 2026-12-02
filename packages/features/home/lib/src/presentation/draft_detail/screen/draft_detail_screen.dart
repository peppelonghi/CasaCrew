import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../tab_studio/uimodel/studio_enum_l10n.dart';
import '../event/draft_detail_event.dart';
import '../uimodel/draft_detail_state.dart';
import '../viewmodel/draft_detail_viewmodel.dart';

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
    DraftDetailViewModel viewModel,
  ) {
    if (event is! DraftDetailEffect) return;
    switch (event) {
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

  static Widget _buildBody(
    UiState<DraftDetailData> state,
    DraftDetailViewModel vm, {
    required bool isWide,
  }) {
    final data = state.data;
    if (data == null || data.draft == null) return const SizedBox.shrink();
    return _DraftDetailContent(
      data: data,
      draft: data.draft!,
      isWide: isWide,
      onIntent: vm.dispatch,
    );
  }
}

class _DraftDetailContent extends StatefulWidget {
  const _DraftDetailContent({
    required this.data,
    required this.draft,
    required this.isWide,
    required this.onIntent,
  });

  final DraftDetailData data;
  final Draft draft;
  final bool isWide;
  final void Function(DraftDetailIntent intent) onIntent;

  @override
  State<_DraftDetailContent> createState() => _DraftDetailContentState();
}

class _DraftDetailContentState extends State<_DraftDetailContent> {
  late final TextEditingController _captionController = TextEditingController(
    text: widget.data.caption,
  );

  @override
  void didUpdateWidget(covariant _DraftDetailContent oldWidget) {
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
    final draft = widget.draft;
    final data = widget.data;

    final header = _buildHeader(l10n, draft);
    final previewCard = _buildPreviewCard(l10n, draft, data);
    final channelsCard = _buildChannelsCard(l10n, data);
    final captionCard = _buildCaptionCard(l10n, data);
    final actionsCard = _buildActionsCard(l10n, data);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: widget.isWide
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                header,
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: previewCard),
                    const SizedBox(width: CasacrewSpacing.kCasacrewSpacingL),
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          channelsCard,
                          const SizedBox(
                            height: CasacrewSpacing.kCasacrewSpacingM,
                          ),
                          captionCard,
                          const SizedBox(
                            height: CasacrewSpacing.kCasacrewSpacingM,
                          ),
                          actionsCard,
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                header,
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                previewCard,
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                channelsCard,
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                captionCard,
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                actionsCard,
              ],
            ),
    );
  }

  Widget _buildHeader(HomeLocalizations l10n, Draft draft) {
    final isProperty = draft.kind == DraftKind.property;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CrewText.labelMedium(
          isProperty
              ? l10n.draftDetailEyebrowProperty
              : l10n.draftDetailEyebrowTopic,
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
        CrewText.headlineMedium(l10n.studioSocialTitle),
      ],
    );
  }

  Widget _buildPreviewCard(
    HomeLocalizations l10n,
    Draft draft,
    DraftDetailData data,
  ) {
    final ImageProvider? previewImage = draft.image != null
        ? MemoryImage(draft.image!)
        : (draft.coverImageUrl != null &&
                  (draft.coverImageUrl!.startsWith('http://') ||
                      draft.coverImageUrl!.startsWith('https://'))
              ? NetworkImage(draft.coverImageUrl!)
              : null);
    final aspectRatio = switch (draft.format) {
      DraftFormat.square => 1.0,
      DraftFormat.vertical => 4 / 5,
      DraftFormat.story => 9 / 16,
    };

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
            value: data.channels.contains(DraftChannel.instagram),
            onChanged: (_) => widget.onIntent(
              const DraftDetailChannelToggled(DraftChannel.instagram),
            ),
          ),
          CrewSwitchRow(
            label: l10n.studioSocialFacebook,
            value: data.channels.contains(DraftChannel.facebook),
            onChanged: (_) => widget.onIntent(
              const DraftDetailChannelToggled(DraftChannel.facebook),
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewSelectField<SocialPublishType>(
            label: l10n.studioSocialPublishTypeLabel,
            value: data.placement,
            items: [
              for (final type in SocialPublishType.values)
                DropdownMenuItem(value: type, child: Text(type.label(l10n))),
            ],
            onChanged: (v) {
              if (v != null) {
                widget.onIntent(DraftDetailPlacementChanged(v));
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
