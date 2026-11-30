import 'dart:typed_data';

import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:file_picker/file_picker.dart';

/// Renderizza la grafica in background e apre il salvataggio file del sistema.
class StudioGraphicExporter {
  StudioGraphicExporter([GraphicExporter? exporter])
    : _exporter = exporter ?? GraphicExporter();

  final GraphicExporter _exporter;

  Future<Uint8List> render(
    GraphicSpec spec,
    GraphicExportFormat format,
  ) => _exporter.export(spec, format: format);

  Future<bool> exportAndSave(
    GraphicSpec spec,
    GraphicExportFormat format,
  ) async {
    final bytes = await render(spec, format);
    final saved = await FilePicker.saveFile(
      fileName: GraphicExporter.fileName(spec, format: format),
      bytes: bytes,
      mimeType: format.mimeType,
    );
    return saved != null;
  }
}
