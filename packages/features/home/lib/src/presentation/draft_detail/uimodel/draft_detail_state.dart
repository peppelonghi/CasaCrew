import 'package:casacrew_domain/casacrew_domain.dart';

abstract final class DraftDetailLimits {
  static const int captionMax = 2200;
}

class DraftDetailData {
  const DraftDetailData({
    this.draft,
    this.channels = const {},
    this.placement = SocialPublishType.feed,
    this.caption = '',
    this.isSaving = false,
    this.isExporting = false,
  });

  factory DraftDetailData.fromDraft(Draft draft) => DraftDetailData(
    draft: draft,
    channels: draft.channels,
    placement: draft.placement ?? SocialPublishType.feed,
    caption: draft.caption,
  );

  final Draft? draft;
  final Set<DraftChannel> channels;
  final SocialPublishType placement;
  final String caption;
  final bool isSaving;
  final bool isExporting;

  bool get showStoryWarning =>
      placement == SocialPublishType.story &&
      draft?.format != DraftFormat.story;

  bool get canSave =>
      draft != null &&
      caption.trim().isNotEmpty &&
      caption.length <= DraftDetailLimits.captionMax &&
      !isSaving;

  bool get canDownload => draft?.image != null && !isExporting;

  DraftDetailData copyWith({
    Draft? draft,
    Set<DraftChannel>? channels,
    SocialPublishType? placement,
    String? caption,
    bool? isSaving,
    bool? isExporting,
  }) => DraftDetailData(
    draft: draft ?? this.draft,
    channels: channels ?? this.channels,
    placement: placement ?? this.placement,
    caption: caption ?? this.caption,
    isSaving: isSaving ?? this.isSaving,
    isExporting: isExporting ?? this.isExporting,
  );
}
