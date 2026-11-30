/// Supported input image formats for Studio uploads.
enum StudioImageFormat {
  jpg(['jpg', 'jpeg']),
  png(['png']),
  webp(['webp']);

  const StudioImageFormat(this.extensions);
  final List<String> extensions;

  static List<String> get allowedExtensions => [
    for (final format in values) ...format.extensions,
  ];

  static StudioImageFormat? fromExtension(String? extension) {
    final normalized = extension?.trim().toLowerCase() ?? '';
    for (final format in values) {
      if (format.extensions.contains(normalized)) return format;
    }
    return null;
  }
}

/// Image upload slots in Studio and their size constraints.
enum StudioImageKind {
  propertyPhoto(maxMb: 12),
  portrait(maxMb: 20),
  logo(maxMb: 12);

  const StudioImageKind({required this.maxMb});
  final int maxMb;
}

enum StudioImageValidationError { unsupportedFormat, fileTooLarge }

sealed class StudioImagePickResult {
  const StudioImagePickResult();
}

final class StudioImagePickSuccess extends StudioImagePickResult {
  final String ref;
  const StudioImagePickSuccess(this.ref);
}

final class StudioImagePickFailure extends StudioImagePickResult {
  final StudioImageValidationError error;
  final StudioImageKind kind;
  const StudioImagePickFailure(this.error, {required this.kind});
}

/// Validates an image's extension and byte size against [kind].
StudioImageValidationError? validateStudioImageFile({
  required String? extension,
  required int sizeBytes,
  required StudioImageKind kind,
}) {
  if (StudioImageFormat.fromExtension(extension) == null) {
    return StudioImageValidationError.unsupportedFormat;
  }
  if (sizeBytes > kind.maxMb * 1024 * 1024) {
    return StudioImageValidationError.fileTooLarge;
  }
  return null;
}
