import 'package:flutter/widgets.dart';

import '../../domain/models/graphic_spec.dart';
import '../../domain/models/graphic_template.dart';
import 'editorial_layout.dart';
import 'graphic_parts.dart';

/// Grafica di un post su un argomento: `drawEditorial` più il riquadro del
/// logo di `drawBrandedEditorial` della vecchia app. Stesse misure.
class EditorialGraphic extends StatelessWidget {
  const EditorialGraphic({super.key, required this.spec});

  final GraphicSpec spec;

  @override
  Widget build(BuildContext context) {
    final t = spec.template;
    final size = spec.settings.format.size;
    final w = size.width, h = size.height;
    const m = EditorialMetrics.margin;
    final layout = measureEditorial(spec).layout;
    final classic = t.layout == TemplateLayout.classic;
    final band = t.layout == TemplateLayout.band;
    final header = layout.header, top = layout.top;

    Widget rect(double x, double y, double rw, double rh, Color color) =>
        Positioned(
          left: x,
          top: y,
          width: rw,
          height: rh,
          child: ColoredBox(color: color),
        );

    List<Widget> lines(
      List<String> rows,
      double y,
      double fontSize,
      double leading, {
      bool bold = false,
    }) => [
      for (var i = 0; i < rows.length; i++)
        Positioned(
          left: m,
          top: y + i * fontSize * leading,
          child: Text(
            rows[i],
            maxLines: 1,
            softWrap: false,
            style: editorialStyle(t, fontSize, bold: bold),
          ),
        ),
    ];

    final photo = spec.photo;
    final portrait = spec.brand.portrait;
    final logo = spec.brand.logo;
    final portraitHeight = (h - top + 64).clamp(0.0, 680.0);

    return graphicCanvasShell(
      size: size,
      background: t.paper,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Foto in alto a tutta larghezza; senza foto, il colore d'accento.
          if (photo != null)
            Positioned(
              left: 0,
              top: header,
              width: w,
              height: top - header,
              child: Image(
                image: photo,
                fit: BoxFit.cover,
                alignment: spec.settings.photoAlignment,
                filterQuality: FilterQuality.high,
              ),
            )
          else
            rect(0, header, w, top - header, t.accent),
          if (band) ...[
            rect(0, top, 18, h - top, t.accent),
            rect(m, top + 31, 64, 6, t.accent),
          ] else if (classic) ...[
            rect(0, header - 7, w, 7, t.accent),
            rect(m, top + 21, 68, 5, t.accent),
          ] else ...[
            rect(w - 150, header / 2 - 3, 86, 6, t.accent),
            rect(m, top + 18, 64, 5, t.accent),
          ],
          // Categoria.
          Positioned(
            left: m,
            top: band ? top + 62 : (classic ? 42 : 35),
            child: Text(
              spec.copy.heading.toUpperCase(),
              maxLines: 1,
              softWrap: false,
              style: editorialStyle(t, classic ? 34 : 28, bold: true),
            ),
          ),
          ...lines(
            layout.titleRows,
            layout.titleY,
            layout.titleSize,
            EditorialMetrics.titleLeading,
            bold: true,
          ),
          ...lines(
            layout.bodyRows,
            layout.bodyY,
            layout.bodySize,
            EditorialMetrics.bodyLeading,
          ),
          if (layout.signatureRows.isNotEmpty) ...[
            rect(m, layout.signatureY - 21, layout.textWidth, 2, t.accent),
            ...lines(
              layout.signatureRows,
              layout.signatureY,
              layout.signatureSize,
              EditorialMetrics.signatureLeading,
              bold: true,
            ),
          ],
          // Ritratto PNG appoggiato in basso a destra, senza cornice.
          if (portrait != null)
            LegacyPortrait(
              image: portrait,
              layout: spec.brand.portraitLayout,
              box: Rect.fromLTWH(
                w - EditorialMetrics.portraitWidth - 12,
                h - portraitHeight,
                EditorialMetrics.portraitWidth,
                portraitHeight,
              ),
              canvas: size,
            ),
          if (logo != null) _logoBox(logo, w, t),
        ],
      ),
    );
  }

  /// Riquadro del logo in alto a destra (`drawBrandedEditorial`).
  Widget _logoBox(ImageProvider logo, double w, TemplateStyle t) {
    final boxHeight = t.layout == TemplateLayout.signature ? 72.0 : 96.0;
    final paper = t.paper;
    final dark =
        (paper.r * 255 * .299 + paper.g * 255 * .587 + paper.b * 255 * .114) <
        128;
    final background = spec.brand.logoOnDark
        ? (dark ? paper : const Color(0xFF051B50))
        : (dark ? const Color(0xFFFFFFFF) : paper);
    return Positioned(
      left: w - 352,
      top: 16,
      width: 288,
      height: boxHeight,
      child: ColoredBox(
        color: background,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Image(
            image: logo,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
      ),
    );
  }
}
