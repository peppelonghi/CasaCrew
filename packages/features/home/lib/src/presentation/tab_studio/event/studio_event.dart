import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import '../uimodel/studio_state.dart';

sealed class StudioIntent extends UiIntent {
  const StudioIntent();
}

class InitStudio extends StudioIntent {
  const InitStudio();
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

class StudioDemoSignatureRequested extends StudioIntent {
  const StudioDemoSignatureRequested();
}

class StudioPortraitRemoved extends StudioIntent {
  const StudioPortraitRemoved();
}

class StudioLogoRemoved extends StudioIntent {
  const StudioLogoRemoved();
}

class StudioPortraitPositionReset extends StudioIntent {
  const StudioPortraitPositionReset();
}

class StudioPrepareSocialPostRequested extends StudioIntent {
  const StudioPrepareSocialPostRequested();
}

sealed class StudioEffect implements UiEffect {
  const StudioEffect();
}

class ShowSocialPostComposerEffect extends StudioEffect {
  final String initialCaption;

  const ShowSocialPostComposerEffect({required this.initialCaption});
}
