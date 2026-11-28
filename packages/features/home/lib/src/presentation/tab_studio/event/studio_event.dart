import 'package:casacrew_core/casacrew_core.dart';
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

class StudioFieldChanged extends StudioIntent {
  final String? title;
  final String? city;
  final String? area;
  final String? sqm;
  final String? rooms;
  final String? baths;
  final String? price;
  final String? energyClass;
  final String? referenceCode;

  const StudioFieldChanged({
    this.title,
    this.city,
    this.area,
    this.sqm,
    this.rooms,
    this.baths,
    this.price,
    this.energyClass,
    this.referenceCode,
  });
}
