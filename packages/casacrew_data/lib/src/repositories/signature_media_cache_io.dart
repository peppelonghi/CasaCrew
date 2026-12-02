import 'dart:io';
import 'dart:typed_data';

/// Implementazione IO (`dart:io`) per lettura e cache su file dei media delle
/// firme.
class SignatureMediaCache {
  SignatureMediaCache({String? cacheDirPath})
      : _cacheDir = Directory(
          cacheDirPath ?? '${Directory.systemTemp.path}/casacrew_signature_media',
        );

  final Directory _cacheDir;

  Future<Uint8List> readLocalFile(String ref) async {
    if (ref.startsWith('data:')) {
      return UriData.parse(ref).contentAsBytes();
    }
    final path = ref.startsWith('file://') ? Uri.parse(ref).toFilePath() : ref;
    return File(path).readAsBytes();
  }

  File _fileFor(String storagePath) {
    final safeName = storagePath.replaceAll('/', '_');
    return File('${_cacheDir.path}/$safeName');
  }

  Future<(String ref, Uint8List bytes)?> readCached(String storagePath) async {
    final file = _fileFor(storagePath);
    if (!await file.exists()) return null;
    return (file.path, await file.readAsBytes());
  }

  Future<String> writeCache(String storagePath, Uint8List bytes) async {
    final file = _fileFor(storagePath);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }
}
