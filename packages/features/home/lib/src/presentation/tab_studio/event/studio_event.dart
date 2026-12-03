import 'dart:async';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import '../uimodel/studio_state.dart';

sealed class StudioIntent extends UiIntent {
  const StudioIntent();
}

class InitStudio extends StudioIntent {
  final Draft? draft;

  const InitStudio({this.draft});
}

class StudioDraftIdsSynced extends StudioIntent {
  final Set<String> existingIds;

  const StudioDraftIdsSynced(this.existingIds);
}

class StudioSignatureSynced extends StudioIntent {
  final DraftSignature? signature;

  const StudioSignatureSynced(this.signature);
}

class StudioRefreshRequested extends StudioIntent {
  final Completer<void>? completer;

  const StudioRefreshRequested({this.completer});
}

class StudioListingUrlChanged extends StudioIntent {
  final String url;

  const StudioListingUrlChanged(this.url);
}

class StudioSyncChanged extends StudioIntent {
  final bool enabled;

  const StudioSyncChanged(this.enabled);
}

class StudioSectionChanged extends StudioIntent {
  final StudioSection section;

  const StudioSectionChanged(this.section);
}

class StudioDemoDataRequested extends StudioIntent {
  const StudioDemoDataRequested();
}

/// "Le mie bozze social →": va al tab Bozze.
class StudioOpenDraftsRequested extends StudioIntent {
  const StudioOpenDraftsRequested();
}

class StudioImportRequested extends StudioIntent {
  const StudioImportRequested();
}

class StudioOpenListingRequested extends StudioIntent {
  const StudioOpenListingRequested();
}

class StudioCoverPhotoSelected extends StudioIntent {
  final String path;

  const StudioCoverPhotoSelected(this.path);
}

class StudioRefreshCoverPhotoRequested extends StudioIntent {
  const StudioRefreshCoverPhotoRequested();
}

class StudioFieldChanged extends StudioIntent {
  final String? title;
  final ListingContract? contract;
  final String? city;
  final String? area;
  final String? sqm;
  final String? rooms;
  final String? baths;
  final String? price;
  final PricePeriod? pricePeriod;
  final String? energyClass;
  final String? referenceCode;

  const StudioFieldChanged({
    this.title,
    this.contract,
    this.city,
    this.area,
    this.sqm,
    this.rooms,
    this.baths,
    this.price,
    this.pricePeriod,
    this.energyClass,
    this.referenceCode,
  });
}

class StudioTemplateSelected extends StudioIntent {
  final String templateId;

  const StudioTemplateSelected(this.templateId);
}

class StudioPostOptionsChanged extends StudioIntent {
  final PostKind? postKind;
  final DateTime? openHouseDate;
  final String? openHouseStart;
  final String? openHouseEnd;
  final String? soldInDays;
  final GraphicFormat? graphicFormat;
  final double? cropX;
  final double? cropY;
  final bool? showPrice;
  final bool? showFacts;

  const StudioPostOptionsChanged({
    this.postKind,
    this.openHouseDate,
    this.openHouseStart,
    this.openHouseEnd,
    this.soldInDays,
    this.graphicFormat,
    this.cropX,
    this.cropY,
    this.showPrice,
    this.showFacts,
  });
}

class StudioSignatureChanged extends StudioIntent {
  final String? brandName;
  final String? brandRole;
  final String? brandContact;
  final String? portraitUrl;
  final double? portraitScale;
  final double? portraitX;
  final double? portraitY;
  final String? logoUrl;
  final bool? logoOnDark;

  const StudioSignatureChanged({
    this.brandName,
    this.brandRole,
    this.brandContact,
    this.portraitUrl,
    this.portraitScale,
    this.portraitX,
    this.portraitY,
    this.logoUrl,
    this.logoOnDark,
  });
}

class StudioCreateSignatureRequested extends StudioIntent {
  const StudioCreateSignatureRequested();
}

/// "Prova l'altra versione del logo Platinum".
class StudioOtherPlatinumLogoRequested extends StudioIntent {
  const StudioOtherPlatinumLogoRequested();
}

class StudioPortraitRemoved extends StudioIntent {
  const StudioPortraitRemoved();
}

class StudioPortraitRestored extends StudioIntent {
  const StudioPortraitRestored();
}

class StudioLogoRemoved extends StudioIntent {
  const StudioLogoRemoved();
}

class StudioLogoRestored extends StudioIntent {
  const StudioLogoRestored();
}

class StudioPortraitPositionReset extends StudioIntent {
  const StudioPortraitPositionReset();
}

class StudioPrepareSocialPostRequested extends StudioIntent {
  final String caption;
  final GraphicCopy? copy;

  const StudioPrepareSocialPostRequested({
    this.caption = '',
    this.copy,
  });
}

class StudioExportFormatChanged extends StudioIntent {
  final GraphicExportFormat format;

  const StudioExportFormatChanged(this.format);
}

class StudioExportRequested extends StudioIntent {
  final GraphicCopy? copy;

  /// Scelto nel pannello "Come vuoi scaricare?". Null: quello dello stato.
  final GraphicExportFormat? format;
  const StudioExportRequested({this.copy, this.format});
}

class StudioCopyPostDataRequested extends StudioIntent {
  const StudioCopyPostDataRequested();
}

class StudioSaveDraftRequested extends StudioIntent {
  final String caption;
  final Set<DraftChannel> channels;
  final SocialPublishType? placement;
  final GraphicCopy? copy;

  const StudioSaveDraftRequested({
    required this.caption,
    this.channels = const {},
    this.placement,
    this.copy,
  });
}

/// Da Bozze o link condiviso: aprire una bozza ([draft]), importare [importUrl]
/// oppure iniziare una nuova grafica (tutto null).
class StudioOpenRequested extends StudioIntent {
  final Draft? draft;
  final String? importUrl;
  const StudioOpenRequested(this.draft, {this.importUrl});
}

/// L'utente ha confermato di sostituire il lavoro corrente.
class StudioOpenConfirmed extends StudioIntent {
  final Draft? draft;
  final String? importUrl;
  const StudioOpenConfirmed(this.draft, {this.importUrl});
}

sealed class StudioEffect implements UiEffect {
  const StudioEffect();
}

class CopyPostDataToClipboardEffect extends StudioEffect {
  const CopyPostDataToClipboardEffect();
}

/// Chiede conferma prima di sostituire il lavoro corrente con [draft],
/// [importUrl] (o con una nuova grafica se null).
class ConfirmReplaceWorkEffect extends StudioEffect {
  final Draft? draft;
  final String? importUrl;
  const ConfirmReplaceWorkEffect(this.draft, {this.importUrl});
}
