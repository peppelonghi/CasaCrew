import 'package:flutter/widgets.dart';
import '../../data/font/graphic_fonts.dart';

import '../../domain/models/agent_brand.dart';
import '../../domain/models/graphic_template.dart';

/// Stile base per la grafica esportata (indipendente dal tema dell'app).
TextStyle graphicTextStyle(
  TemplateStyle template,
  double fontSize, {
  Color? color,
  bool bold = false,
  double height = 1.0,
}) => TextStyle(
  fontFamily: template.font.family,
  package: graphicsPackage,
  fontSize: fontSize,
  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
  color: color ?? template.ink,
  height: height,
  letterSpacing: 0,
);

/// Contenitore radice a dimensione reale (1080 × altezza formato), immune al textScale.
Widget graphicCanvasShell({
  required Size size,
  required Color background,
  required Widget child,
}) => MediaQuery(
  data: const MediaQueryData(textScaler: TextScaler.noScaling),
  child: Directionality(
    textDirection: TextDirection.ltr,
    child: SizedBox.fromSize(
      size: size,
      child: ColoredBox(color: background, child: child),
    ),
  ),
);

/// Una riga di testo che si rimpicciolisce per stare nella larghezza
/// (sostituisce il loop "riduci il font finché ci sta" del vecchio canvas).
class FitLine extends StatelessWidget {
  const FitLine(
    this.text,
    this.style, {
    super.key,
    this.alignment = Alignment.centerLeft,
  });

  final String text;
  final TextStyle style;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: alignment,
    child: Text(text, style: style, maxLines: 1, softWrap: false),
  );
}

/// Ritratto appoggiato in basso nel suo box, regolabile in scala e posizione.
class PortraitBox extends StatelessWidget {
  const PortraitBox({
    super.key,
    required this.image,
    required this.layout,
    required this.box,
  });
  final ImageProvider image;
  final PortraitLayout layout;
  final Rect box;

  @override
  Widget build(BuildContext context) {
    final scale = layout.scale.clamp(50, 200) / 100;
    final w = box.width * scale, h = box.height * scale;
    final dx = layout.x.clamp(-100, 100) / 100 * box.width * .5;
    final dy = layout.y.clamp(-100, 100) / 100 * box.height * .5;
    return Positioned(
      left: box.left + (box.width - w) / 2 + dx,
      top: box.bottom - h + dy,
      width: w,
      height: h,
      child: Image(
        image: image,
        fit: BoxFit.contain,
        alignment: Alignment.bottomCenter,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}

/// `portraitBox` della vecchia app (`lib/portrait-layout.ts`): ai valori di
/// partenza il ritratto sta in basso al centro del suo box; scala e
/// spostamenti lo portano verso i bordi della grafica [canvas] restando
/// sempre tutto visibile. Serve la dimensione vera dell'immagine.
Rect legacyPortraitRect({
  required Size image,
  required Rect box,
  required Size canvas,
  required PortraitLayout layout,
}) {
  final iw = image.width, ih = image.height;
  final fit = (box.width / iw) < (box.height / ih)
      ? box.width / iw
      : box.height / ih;
  if (layout.scale == 100 && layout.x == 0 && layout.y == 0) {
    return Rect.fromLTWH(
      box.left + (box.width - iw * fit) / 2,
      box.top + box.height - ih * fit,
      iw * fit,
      ih * fit,
    );
  }
  final scale = [
    fit * layout.scale / 100,
    canvas.width / iw,
    canvas.height / ih,
  ].reduce((a, b) => a < b ? a : b);
  final pw = iw * scale, ph = ih * scale;
  final bx = (box.left + box.width / 2 - pw / 2).clamp(0.0, canvas.width - pw);
  final by = (box.top + box.height - ph).clamp(0.0, canvas.height - ph);
  return Rect.fromLTWH(
    bx + layout.x / 100 * (layout.x < 0 ? bx : canvas.width - pw - bx),
    by + layout.y / 100 * (layout.y < 0 ? by : canvas.height - ph - by),
    pw,
    ph,
  );
}

/// Ritratto posizionato esattamente come la vecchia app
/// ([legacyPortraitRect]). Va messo direttamente in uno [Stack].
class LegacyPortrait extends StatefulWidget {
  const LegacyPortrait({
    super.key,
    required this.image,
    required this.layout,
    required this.box,
    required this.canvas,
  });

  final ImageProvider image;
  final PortraitLayout layout;
  final Rect box;
  final Size canvas;

  @override
  State<LegacyPortrait> createState() => _LegacyPortraitState();
}

class _LegacyPortraitState extends State<LegacyPortrait> {
  ImageStream? _stream;
  late final ImageStreamListener _listener = ImageStreamListener(
    (info, _) {
      final size = Size(
        info.image.width.toDouble(),
        info.image.height.toDouble(),
      );
      // Immagine già in cache: arriva subito, mentre si sta costruendo.
      if (_resolving) {
        _size = size;
      } else if (mounted) {
        setState(() => _size = size);
      }
    },
    onError: (_, _) {},
  );
  Size? _size;
  bool _resolving = false;

  void _resolve() {
    final stream = widget.image.resolve(ImageConfiguration.empty);
    if (_stream != null && stream.key != null && stream.key == _stream!.key) {
      return;
    }
    _stream?.removeListener(_listener);
    _resolving = true;
    _stream = stream..addListener(_listener);
    _resolving = false;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _resolve();
  }

  @override
  void didUpdateWidget(covariant LegacyPortrait oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.image != widget.image) {
      _size = null;
      _resolve();
    }
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = _size;
    if (size == null || size.isEmpty) {
      return const Positioned(left: 0, top: 0, child: SizedBox.shrink());
    }
    final rect = legacyPortraitRect(
      image: size,
      box: widget.box,
      canvas: widget.canvas,
      layout: widget.layout,
    );
    return Positioned.fromRect(
      rect: rect,
      child: Image(
        image: widget.image,
        fit: BoxFit.fill,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
