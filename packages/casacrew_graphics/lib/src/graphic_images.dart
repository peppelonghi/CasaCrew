import 'package:flutter/painting.dart';

import 'graphic_image_file_stub.dart'
    if (dart.library.io) 'graphic_image_file_io.dart';

/// Riferimento alla foto demo, usabile al posto di un URL.
const String demoPropertyPhoto = 'demo:property';

/// URL di rete, file locale oppure [demoPropertyPhoto] → immagine.
ImageProvider graphicImage(String ref) {
  if (ref == demoPropertyPhoto) {
    return const AssetImage(
      'assets/demo/property.jpg',
      package: 'casacrew_graphics',
    );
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
