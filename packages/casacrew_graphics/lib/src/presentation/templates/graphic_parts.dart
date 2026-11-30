import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/models/agent_brand.dart';
import '../../domain/models/graphic_template.dart';

/// Stile base per la grafica esportata (indipendente dal tema dell'app).
TextStyle graphicTextStyle(
  TemplateStyle template,
  double fontSize, {
  Color? color,
  bool bold = false,
  double height = 1.0,
}) => GoogleFonts.getFont(
  template.fontFamily,
  fontSize: fontSize,
  fontWeight: bold ? FontWeight.w800 : FontWeight.w400,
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
