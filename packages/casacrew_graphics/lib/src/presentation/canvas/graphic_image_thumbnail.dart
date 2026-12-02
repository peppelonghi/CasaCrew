import 'package:flutter/widgets.dart';

import '../../data/image/graphic_images.dart';

/// Miniatura di un'immagine scelta per la grafica (foto, ritratto), così si
/// vede cosa è stato caricato anche fuori dall'anteprima.
/// [ref] è lo stesso riferimento di `graphicImage` (file, URL, demo).
class GraphicImageThumbnail extends StatelessWidget {
  const GraphicImageThumbnail({
    super.key,
    required this.ref,
    this.height = 120,
    this.fit = BoxFit.cover,
  });

  final String ref;
  final double height;

  /// `cover` per una foto, `contain` per un ritratto scontornato.
  final BoxFit fit;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: SizedBox(
      height: height,
      width: double.infinity,
      child: Image(
        image: graphicImage(ref),
        fit: fit,
        filterQuality: FilterQuality.medium,
        errorBuilder: (_, _, _) => const SizedBox.shrink(),
      ),
    ),
  );
}
