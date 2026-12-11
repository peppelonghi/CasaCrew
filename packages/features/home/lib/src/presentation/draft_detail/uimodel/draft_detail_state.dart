import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/painting.dart';

import '../../tab_studio/uimodel/studio_enum_l10n.dart';
import '../event/draft_detail_event.dart';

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
    this.isWritingCaption = false,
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

  /// «Crea con l'AI» sulla didascalia in corso.
  final bool isWritingCaption;

  bool get hasDraft => draft != null;

  bool get showStoryWarning =>
      placement == SocialPublishType.story &&
      draft?.format != DraftFormat.story;

  bool get canSave =>
      draft != null &&
      caption.trim().isNotEmpty &&
      caption.length <= DraftDetailLimits.captionMax &&
      !isSaving;

  bool get canDownload => draft?.image != null && !isExporting;

  /// «Crea con l'AI» sulla didascalia: solo per le bozze immobile salvate
  /// (il server legge i dati dell'immobile dalla bozza). Per i post su un
  /// argomento c'è «Crea con l'AI» in Contenuti social.
  bool get canWriteCaption =>
      draft?.kind == DraftKind.property &&
      (draft?.id.isNotEmpty ?? false) &&
      !isWritingCaption;

  bool get showWriteCaption => draft?.kind == DraftKind.property;

  String headerEyebrow(HomeLocalizations l10n) =>
      draft?.kind == DraftKind.property
          ? l10n.draftDetailEyebrowProperty
          : l10n.draftDetailEyebrowTopic;

  ImageProvider? get previewImage {
    final d = draft;
    if (d == null) return null;
    if (d.image != null) return MemoryImage(d.image!);
    final cover = d.coverImageUrl;
    if (cover != null &&
        (cover.startsWith('http://') || cover.startsWith('https://'))) {
      return NetworkImage(cover);
    }
    return null;
  }

  double get previewAspectRatio => switch (draft?.format) {
    DraftFormat.square => 1.0,
    DraftFormat.story => 9 / 16,
    DraftFormat.vertical || null => 4 / 5,
  };

  bool get isInstagramSelected => channels.contains(DraftChannel.instagram);

  bool get isFacebookSelected => channels.contains(DraftChannel.facebook);

  DraftDetailIntent get toggleInstagramIntent =>
      const DraftDetailChannelToggled(DraftChannel.instagram);

  DraftDetailIntent get toggleFacebookIntent =>
      const DraftDetailChannelToggled(DraftChannel.facebook);

  int get selectedPlacementIndex => SocialPublishType.values.indexOf(placement);

  List<String> placementLabels(HomeLocalizations l10n) => [
    for (final type in SocialPublishType.values) type.label(l10n),
  ];

  DraftDetailIntent placementIntentAt(int index) =>
      DraftDetailPlacementChanged(SocialPublishType.values[index]);

  DraftDetailData copyWith({
    Draft? draft,
    Set<DraftChannel>? channels,
    SocialPublishType? placement,
    String? caption,
    bool? isSaving,
    bool? isExporting,
    bool? isWritingCaption,
  }) => DraftDetailData(
    draft: draft ?? this.draft,
    channels: channels ?? this.channels,
    placement: placement ?? this.placement,
    caption: caption ?? this.caption,
    isSaving: isSaving ?? this.isSaving,
    isExporting: isExporting ?? this.isExporting,
    isWritingCaption: isWritingCaption ?? this.isWritingCaption,
  );
}
