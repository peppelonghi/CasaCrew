import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

/// Apre il file picker di sistema per scegliere un'immagine e restituisce
/// il riferimento usabile da `graphicImage` (URI `data:` su web, path locale altrove).
Future<String?> pickStudioImageRef() async {
  final files = await FilePicker.pickFiles(type: FileType.image);
  final file = files.singleOrNull;
  if (file == null) return null;
  if (kIsWeb) {
    final bytes = await file.readAsBytes();
    return UriData.fromBytes(bytes).toString();
  }
  return file.path;
}
