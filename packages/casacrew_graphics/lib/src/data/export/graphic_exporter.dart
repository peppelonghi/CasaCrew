import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:image/image.dart' as img;
import 'package:screenshot/screenshot.dart';

import '../../domain/models/graphic_export_format.dart';
import '../font/graphic_fonts.dart';
import '../../domain/models/graphic_spec.dart';
import '../../presentation/canvas/graphic_canvas.dart';

/// Esporta la grafica in PNG o JPG a piena risoluzione, senza mostrarla a schermo.
///
/// Funziona su iOS, Android, desktop e web.
class GraphicExporter {
  GraphicExporter([ScreenshotController? controller])
    : _controller = controller ?? ScreenshotController();

  final ScreenshotController _controller;

  /// Exports [spec] in the requested [format].
  Future<Uint8List> export(
    GraphicSpec spec, {
    GraphicExportFormat format = GraphicExportFormat.png,
    int jpgQuality = 92,
  }) => switch (format) {
    GraphicExportFormat.png => exportPng(spec),
    GraphicExportFormat.jpg => exportJpg(spec, quality: jpgQuality),
  };

  Future<Uint8List> exportPng(GraphicSpec spec) async {
    // Le immagini devono essere già decodificate, altrimenti escono vuote.
    for (final image in spec.images) {
      await _precache(image);
    }
    // Mai con un font di riserva: o il font del template è pronto, o
    // GraphicFontUnavailable.
    await GraphicFonts.ensureLoaded(spec.template.font);

    final size = spec.settings.format.size;
    return _controller.captureFromWidget(
      SizedBox.fromSize(
        size: size,
        child: GraphicCanvas(spec: spec),
      ),
      targetSize: size,
      pixelRatio: 1, // le misure del widget sono già pixel reali
      delay: const Duration(milliseconds: 50),
    );
  }

  /// Esporta la grafica in JPEG a piena risoluzione (conversione in background).
  Future<Uint8List> exportJpg(GraphicSpec spec, {int quality = 92}) async {
    final png = await exportPng(spec);
    return compute(_encodePngBytesAsJpg, (png: png, quality: quality));
  }

  Future<void> _precache(ImageProvider provider) {
    final completer = Completer<void>();
    final stream = provider.resolve(ImageConfiguration.empty);
    late final ImageStreamListener listener;
    listener = ImageStreamListener(
      (_, _) {
        stream.removeListener(listener);
        if (!completer.isCompleted) completer.complete();
      },
      onError: (error, stackTrace) {
        stream.removeListener(listener);
        if (!completer.isCompleted) completer.completeError(error, stackTrace);
      },
    );
    stream.addListener(listener);
    return completer.future;
  }

  /// Nome file come nella vecchia app: `casa-crew-<rif o città>-<formato>.<ext>`
  static String fileName(
    GraphicSpec spec, {
    GraphicExportFormat format = GraphicExportFormat.png,
  }) {
    final ref = spec.data.reference.trim();
    final slug = (ref.isNotEmpty ? ref : spec.data.city)
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    return 'casa-crew-${slug.isEmpty ? 'grafica' : slug}-${spec.settings.format.name}.${format.extension}';
  }
}

Uint8List _encodePngBytesAsJpg(({Uint8List png, int quality}) args) {
  final decoded = img.decodePng(args.png);
  if (decoded == null) {
    throw StateError(
      'Impossibile decodificare il PNG per la conversione JPG.',
    );
  }
  return Uint8List.fromList(img.encodeJpg(decoded, quality: args.quality));
}
