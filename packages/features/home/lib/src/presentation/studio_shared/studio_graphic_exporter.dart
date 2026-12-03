import 'dart:typed_data';

import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:file_picker/file_picker.dart';

/// Renderizza la grafica in background e apre il salvataggio file del sistema.
class StudioGraphicExporter {
  StudioGraphicExporter([GraphicExporter? exporter])
    : _exporter = exporter ?? GraphicExporter();

  final GraphicExporter _exporter;

  /// Carica il font del template e misura i testi con le stesse scatole
  /// dei template. Null se tutto sta. Lancia [GraphicFontUnavailable] se il
  /// font non si carica.
  Future<GraphicOverflow?> checkText(GraphicSpec spec) async {
    await GraphicFonts.ensureLoaded(spec.template.font);
    return graphicTextFit(spec).overflow;
  }

  Future<Uint8List> render(
    GraphicSpec spec,
    GraphicExportFormat format, {
    int jpgQuality = 92,
  }) => _exporter.export(spec, format: format, jpgQuality: jpgQuality);

  Future<bool> exportAndSave(
    GraphicSpec spec,
    GraphicExportFormat format,
  ) async {
    final bytes = await render(spec, format);
    return saveBytes(
      fileName: GraphicExporter.fileName(spec, format: format),
      bytes: bytes,
      format: format,
    );
  }

  Future<bool> saveBytes({
    required String fileName,
    required Uint8List bytes,
    GraphicExportFormat format = GraphicExportFormat.png,
  }) async {
    final saved = await FilePicker.saveFile(
      fileName: fileName,
      bytes: bytes,
      mimeType: format.mimeType,
    );
    return saved != null;
  }
}
