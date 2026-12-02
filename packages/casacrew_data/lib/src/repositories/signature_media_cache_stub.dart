import 'dart:typed_data';

/// Implementazione Web (senza `dart:io`) per lettura e cache locale dei media
/// delle firme.
class SignatureMediaCache {
  const SignatureMediaCache({String? cacheDirPath});

  Future<Uint8List> readLocalFile(String ref) async {
    if (ref.startsWith('data:')) {
      return UriData.parse(ref).contentAsBytes();
    }
    throw UnsupportedError('Lettura file locali non supportata su questa piattaforma: $ref');
  }

  Future<(String ref, Uint8List bytes)?> readCached(String storagePath) async => null;

  Future<String> writeCache(String storagePath, Uint8List bytes) async =>
      UriData.fromBytes(bytes, mimeType: _mimeTypeFor(storagePath)).toString();

  static String _mimeTypeFor(String path) {
    final lower = path.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }
}
