import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image/image.dart' as img;
import 'package:screenshot/screenshot.dart';

import 'graphic_canvas.dart';

/// Formati di esportazione supportati da [GraphicExporter].
enum GraphicExportFormat { png, jpg }

/// Esporta la grafica in PNG o JPG a piena risoluzione, senza mostrarla a schermo.
///
/// Funziona su iOS, Android, desktop e web.
class GraphicExporter {
  GraphicExporter([ScreenshotController? controller])
      : _controller = controller ?? ScreenshotController();

  final ScreenshotController _controller;

  Future<Uint8List> exportPng(BuildContext context, GraphicSpec spec) async {
    // Le immagini devono essere già decodificate, altrimenti escono vuote.
    for (final image in spec.images) {
      await precacheImage(image, context);
    }
    // I font Google si scaricano al primo uso: li richiedo e aspetto,
    // altrimenti l'immagine uscirebbe con il font di sistema.
    GoogleFonts.getFont(spec.template.fontFamily, fontWeight: FontWeight.w400);
    GoogleFonts.getFont(spec.template.fontFamily, fontWeight: FontWeight.w800);
    await GoogleFonts.pendingFonts();
    if (!context.mounted) throw StateError('Schermata chiusa durante l’export.');

    final size = spec.settings.format.size;
    return _controller.captureFromWidget(
      SizedBox.fromSize(size: size, child: GraphicCanvas(spec: spec)),
      context: context,
      targetSize: size,
      pixelRatio: 1, // le misure del widget sono già pixel reali
      delay: const Duration(milliseconds: 50),
    );
  }

  /// Esporta la grafica in JPEG a piena risoluzione.
  Future<Uint8List> exportJpg(
    BuildContext context,
    GraphicSpec spec, {
    int quality = 92,
  }) async {
    final png = await exportPng(context, spec);
    final decoded = img.decodePng(png);
    if (decoded == null) {
      throw StateError('Impossibile decodificare il PNG per la conversione JPG.');
    }
    return Uint8List.fromList(img.encodeJpg(decoded, quality: quality));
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
    final ext = switch (format) {
      GraphicExportFormat.png => 'png',
      GraphicExportFormat.jpg => 'jpg',
    };
    return 'casa-crew-${slug.isEmpty ? 'grafica' : slug}-${spec.settings.format.name}.$ext';
  }
}
