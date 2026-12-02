import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';

import 'studio_image_kind.dart';

// Testi comuni a Studio Grafiche e Contenuti social.

extension DraftTopicL10n on DraftTopic {
  String label(HomeLocalizations l10n) => switch (this) {
    DraftTopic.curiosita => l10n.studioTopicCuriosita,
    DraftTopic.consigliVendita => l10n.studioTopicConsigliVendita,
    DraftTopic.consigliAcquisto => l10n.studioTopicConsigliAcquisto,
  };
}

extension DraftIssueL10n on DraftIssue {
  String label(HomeLocalizations l10n) => switch (this) {
    DraftIssue.missingTitle => l10n.studioErrMissingTitle,
    DraftIssue.titleTooLong => l10n.studioErrTitleTooLong,
    DraftIssue.missingCity => l10n.studioErrMissingCity,
    DraftIssue.invalidSqm => l10n.studioErrInvalidSqm,
    DraftIssue.invalidRooms => l10n.studioErrInvalidRooms,
    DraftIssue.invalidBaths => l10n.studioErrInvalidBaths,
    DraftIssue.invalidPrice => l10n.studioErrInvalidPrice,
    DraftIssue.newListingRequiresSale => l10n.studioErrPostNewRequiresSale,
    DraftIssue.soldRequiresDays => l10n.studioErrPostSoldRequiresDays,
    DraftIssue.soldRequiresSale => l10n.studioErrPostSoldRequiresSale,
    DraftIssue.openHouseMissingDate => l10n.studioErrPostOpenHouseMissingDate,
    DraftIssue.openHouseInvalidTimeRange =>
      l10n.studioErrPostOpenHouseInvalidTimeRange,
    DraftIssue.bodyTooLong => l10n.studioErrBodyTooLong,
  };
}

extension GraphicFormatL10n on GraphicFormat {
  String localizedLabel(HomeLocalizations l10n) => switch (this) {
    GraphicFormat.vertical => l10n.studioFormatVertical,
    GraphicFormat.square => l10n.studioFormatSquare,
    GraphicFormat.story => l10n.studioFormatStory,
  };
}

extension SocialPublishTypeL10n on SocialPublishType {
  String label(HomeLocalizations l10n) => switch (this) {
    SocialPublishType.feed => l10n.studioSocialPublishFeed,
    SocialPublishType.story => l10n.studioSocialPublishStory,
  };
}

extension StudioImageValidationErrorL10n on StudioImageValidationError {
  String label(HomeLocalizations l10n, {required StudioImageKind kind}) =>
      switch (this) {
        StudioImageValidationError.unsupportedFormat =>
          l10n.studioErrImageUnsupportedFormat,
        StudioImageValidationError.fileTooLarge =>
          l10n.studioErrImageTooLarge(kind.maxMb),
      };
}
