import 'package:flutter/painting.dart';

import 'graphic_image_file_stub.dart'
    if (dart.library.io) 'graphic_image_file_io.dart';

/// Riferimento alla foto demo, usabile al posto di un URL.
const String demoPropertyPhoto = 'demo:property';

/// Ritratto della firma di esempio (vecchia app: `/assets/consultant.png`).
const String demoConsultantPortrait = 'demo:consultant';

/// Logo RE/MAX Platinum scuro, per sfondi chiari
/// (vecchia app: `branding.darkLogo`).
const String demoPlatinumLogoDark = 'demo:logo-dark';

/// Logo RE/MAX Platinum chiaro, per sfondi scuri
/// (vecchia app: `branding.lightLogo`).
const String demoPlatinumLogoLight = 'demo:logo-light';

/// Mongolfiera sopra la fascia di Platinum classico
/// (vecchia app: `/marketing-demo/platinum-balloon.png`).
const String platinumBalloon = 'demo:balloon';

const Map<String, String> _demoAssets = {
  platinumBalloon: 'assets/demo/platinum-balloon.png',
  demoPropertyPhoto: 'assets/demo/property.jpg',
  demoConsultantPortrait: 'assets/demo/consultant.png',
  demoPlatinumLogoDark: 'assets/demo/platinum-dark.png',
  demoPlatinumLogoLight: 'assets/demo/platinum-cream.png',
};

/// URL di rete, file locale oppure [demoPropertyPhoto] → immagine.
ImageProvider graphicImage(String ref) {
  if (_demoAssets[ref] case final asset?) {
    return AssetImage(asset, package: 'casacrew_graphics');
  }
  if (ref.startsWith('data:')) {
    return MemoryImage(UriData.parse(ref).contentAsBytes());
  }
  if (ref.startsWith('http://') ||
      ref.startsWith('https://') ||
      ref.startsWith('blob:')) {
    return NetworkImage(ref);
  }
  return localFileImage(ref);
}
