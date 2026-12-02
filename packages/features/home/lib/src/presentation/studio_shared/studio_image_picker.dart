import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_home/src/presentation/studio_shared/graphic_l10n.dart';
import 'package:casacrew_home/src/presentation/studio_shared/studio_image_kind.dart';

/// Opens the system file picker for JPG/PNG/WebP images matching [kind].
Future<StudioImagePickResult?> pickStudioImageRef({
  required StudioImageKind kind,
}) async {
  final files = await FilePicker.pickFiles(
    type: FileType.custom,
    allowedExtensions: StudioImageFormat.allowedExtensions,
  );
  final file = files.singleOrNull;
  if (file == null) return null;

  final ext = file.extension ?? _extensionFromName(file.name);
  final formatError = validateStudioImageFile(
    extension: ext,
    sizeBytes: 0,
    kind: kind,
  );
  if (formatError != null) {
    return StudioImagePickFailure(formatError, kind: kind);
  }

  final bytes = await file.readAsBytes();
  final sizeError = validateStudioImageFile(
    extension: ext,
    sizeBytes: bytes.length,
    kind: kind,
  );
  if (sizeError != null) {
    return StudioImagePickFailure(sizeError, kind: kind);
  }

  if (kIsWeb) {
    return StudioImagePickSuccess(UriData.fromBytes(bytes).toString());
  }

  final path = file.path;
  if (path == null) return null;
  return StudioImagePickSuccess(path);
}

/// Picks a Studio image matching [kind], showing a localized snackbar on error.
Future<String?> pickValidatedStudioImage(
  BuildContext context, {
  required StudioImageKind kind,
}) async {
  final l10n = HomeLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final result = await pickStudioImageRef(kind: kind);
  if (!context.mounted) return null;
  return switch (result) {
    null => null,
    StudioImagePickSuccess(:final ref) => ref,
    StudioImagePickFailure(:final error, :final kind) => () {
        messenger.showSnackBar(
          SnackBar(content: Text(error.label(l10n, kind: kind))),
        );
        return null;
      }(),
  };
}

String? _extensionFromName(String name) {
  final dot = name.lastIndexOf('.');
  if (dot < 0 || dot == name.length - 1) return null;
  return name.substring(dot + 1);
}
