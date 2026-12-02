import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:flutter/material.dart';

import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_home/src/presentation/studio_shared/studio_image_resolution.dart';

/// Resolves the pixel dimensions of [imageRef] and shows either a subtle
/// resolution label or an upscale warning for [format].
class StudioPhotoResolutionBadge extends StatefulWidget {
  const StudioPhotoResolutionBadge({
    super.key,
    required this.imageRef,
    required this.format,
  });

  final String imageRef;
  final GraphicFormat format;

  @override
  State<StudioPhotoResolutionBadge> createState() =>
      _StudioPhotoResolutionBadgeState();
}

class _StudioPhotoResolutionBadgeState
    extends State<StudioPhotoResolutionBadge> {
  ImageStream? _stream;
  ImageStreamListener? _listener;
  ImageResolutionInfo? _info;

  @override
  void initState() {
    super.initState();
    _resolve();
  }

  @override
  void didUpdateWidget(covariant StudioPhotoResolutionBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageRef != widget.imageRef) {
      _info = null;
      _resolve();
    }
  }

  void _resolve() {
    _detach();
    final stream = graphicImage(widget.imageRef).resolve(ImageConfiguration.empty);
    final listener = ImageStreamListener(
      (imageInfo, _) {
        if (!mounted) return;
        setState(() {
          _info = ImageResolutionInfo(
            width: imageInfo.image.width,
            height: imageInfo.image.height,
          );
        });
      },
      onError: (_, _) {
        if (!mounted) return;
        setState(() => _info = null);
      },
    );
    _stream = stream;
    _listener = listener;
    stream.addListener(listener);
  }

  void _detach() {
    if (_stream != null && _listener != null) {
      _stream!.removeListener(_listener!);
    }
    _stream = null;
    _listener = null;
  }

  @override
  void dispose() {
    _detach();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final info = _info;
    if (info == null) return const SizedBox.shrink();
    final l10n = HomeLocalizations.of(context)!;

    if (info.isUpscaledFor(widget.format)) {
      return CrewInlineNotice(
        tone: CrewNoticeTone.warning,
        message: l10n.studioPhotoUpscaleWarning(
          info.width,
          info.height,
          widget.format.size.width.toInt(),
          widget.format.size.height.toInt(),
        ),
      );
    }

    return CrewText.bodySmall(
      l10n.studioPhotoResolutionPx(info.width, info.height),
    );
  }
}
