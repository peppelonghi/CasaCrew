/// Supported output image formats for graphic export.
enum GraphicExportFormat {
  png(extension: 'png', mimeType: 'image/png'),
  jpg(extension: 'jpg', mimeType: 'image/jpeg');

  const GraphicExportFormat({
    required this.extension,
    required this.mimeType,
  });

  final String extension;
  final String mimeType;
}
