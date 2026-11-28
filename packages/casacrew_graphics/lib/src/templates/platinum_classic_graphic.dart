import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

import '../graphic_models.dart';
import '../graphic_template.dart';
import 'graphic_parts.dart';

/// Layout "Platinum classico" disegnato con widget.
///
/// Va sempre renderizzato a dimensione reale (1080 × altezza del formato):
/// tutte le misure sono pixel dell'immagine finale. Per l'anteprima lo
/// rimpicciolisce [GraphicCanvas] con un FittedBox.
///
/// ┌ header 155 ─────────────────────────────┐
/// │ [logo 375]  OPEN HOUSE / IN VENDITA     │
/// ├──────────────── foto ───────────────────┤
/// │ (badge)                       (ritratto) │
/// ├ fascia (32% · max 420) ─────────────────┤
/// │ • dati │ TITOLO / zona / firma          │
/// │ prezzo │                                 │
/// └─────────────────────────────────────────┘
class PlatinumClassicGraphic extends StatelessWidget {
  const PlatinumClassicGraphic({
    super.key,
    required this.template,
    required this.data,
    required this.brand,
    required this.settings,
    required this.photo,
    this.post,
    this.badge,
  });

  final TemplateStyle template;
  final ListingData data;
  final AgentBrand brand;
  final GraphicSettings settings;
  final ImageProvider photo;
  final PostSettings? post;

  /// Immagine decorativa che sporge sopra la fascia (la vecchia mongolfiera).
  final ImageProvider? badge;

  static const double _header = 155;
  static const double _logoBoxWidth = 375;
  static const double _leftColumn = 235;
  static const double _portraitLeft = 605;

  static const Color _logoPaper = Color(0xFFF7F5EF);
  static const Color _divider = Color(0xFF345285);

  @override
  Widget build(BuildContext context) {
    final size = settings.format.size;
    final footer = math.min(420.0, size.height * .32);
    final blue = template.paper;
    final white = template.ink;
    final hasPortrait = brand.portrait != null;

    TextStyle style(double fontSize, {bool bold = false}) => GoogleFonts.getFont(
          template.fontFamily,
          fontSize: fontSize,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w400,
          color: white,
          height: 1.0,
          letterSpacing: 0,
        );

    final p = post;
    final heading = p?.heading ?? 'IN ${data.contract == ListingContract.vendita ? 'VENDITA' : 'AFFITTO'}';
    final showPrice = settings.showPrice && p?.kind != PostKind.venduto;
    final price = showPrice ? formatPrice(data) : '';
    final facts = settings.showFacts ? listingFacts(data) : const <String>[];
    // Nel quadrato la fascia è più bassa: si alza l'inizio dei dati.
    final tall = footer >= 400;

    final header = SizedBox(
      height: _header,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: _logoBoxWidth,
            color: brand.logoOnDark ? blue : _logoPaper,
            padding: const EdgeInsets.fromLTRB(35, 15, 40, 15),
            alignment: Alignment.center,
            child: brand.logo != null
                ? Image(image: brand.logo!, fit: BoxFit.contain)
                : FitLine(
                    brand.name.isEmpty ? 'IL TUO LOGO' : brand.name.toUpperCase(),
                    style(30, bold: true).copyWith(color: brand.logoOnDark ? white : blue),
                  ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(30, 25, 35, 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FitLine(heading, style(p?.kind == PostKind.openHouse ? 68 : 48, bold: true)),
                  if (p != null && p.detail.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    FitLine(p.detail, style(30)),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );

    final photoArea = Expanded(
      child: Image(
        image: photo,
        fit: BoxFit.cover,
        alignment: settings.photoAlignment,
        width: double.infinity,
        filterQuality: FilterQuality.high,
      ),
    );

    final leftColumn = SizedBox(
      width: _leftColumn,
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, tall ? 108 : 80, 19, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final f in facts)
              Padding(
                padding: const EdgeInsets.only(bottom: 19),
                child: FitLine('• $f', style(30)),
              ),
            const Spacer(),
            if (price.isNotEmpty) FitLine(price, style(34, bold: true)),
            SizedBox(height: data.energy.isEmpty ? 58 : 28),
            if (data.energy.isNotEmpty) ...[
              // Può uscire dalla colonna: nell'originale era larga 530.
              SizedBox(
                height: 20,
                child: OverflowBox(
                  alignment: Alignment.centerLeft,
                  maxWidth: 530,
                  child: FitLine('Classe energetica ${data.energy}', style(17)),
                ),
              ),
              const SizedBox(height: 11),
            ],
          ],
        ),
      ),
    );

    final titleSize = (template.titleSize * .72).roundToDouble();
    final titleColumn = SizedBox(
      width: hasPortrait ? 335 : 760,
      child: Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              (data.title.isEmpty ? 'Il tuo immobile' : data.title).toUpperCase(),
              style: style(titleSize, bold: true).copyWith(height: 51 / titleSize),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            if (data.area.isNotEmpty) FitLine(data.area, style(27, bold: true)),
            if (data.city.isNotEmpty) ...[
              const SizedBox(height: 6),
              FitLine(data.city, style(27, bold: true)),
            ],
            const Spacer(),
            if (data.reference.isNotEmpty) ...[
              FitLine('RIF: ${data.reference}', style(23)),
              const SizedBox(height: 14),
            ],
            if (brand.name.isNotEmpty) FitLine(brand.name, style(31, bold: true)),
            if (brand.role.isNotEmpty) ...[
              const SizedBox(height: 6),
              FitLine(brand.role, style(21)),
            ],
            if (brand.contact.isNotEmpty) ...[
              const SizedBox(height: 6),
              FitLine(brand.contact, style(23)),
            ],
          ],
        ),
      ),
    );

    final band = Container(
      height: footer,
      color: blue,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          leftColumn,
          Padding(
            padding: EdgeInsets.only(top: tall ? 100 : 72, bottom: 25),
            child: Container(width: 2, color: _divider),
          ),
          const SizedBox(width: 18),
          titleColumn,
        ],
      ),
    );

    return MediaQuery(
      // La grafica non deve seguire la dimensione testo scelta dall'utente.
      data: const MediaQueryData(textScaler: TextScaler.noScaling),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox.fromSize(
          size: size,
          child: ColoredBox(
            color: blue,
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                Positioned.fill(child: Column(children: [header, photoArea, band])),
                if (badge != null)
                  Positioned(
                    left: 12,
                    top: size.height - footer - 142,
                    width: 202,
                    height: 222,
                    child: Image(image: badge!, fit: BoxFit.contain, alignment: Alignment.bottomCenter),
                  ),
                if (hasPortrait)
                  PortraitBox(
                    image: brand.portrait!,
                    layout: brand.portraitLayout,
                    box: Rect.fromLTWH(
                      _portraitLeft,
                      size.height - footer - 55,
                      size.width - _portraitLeft,
                      footer + 55,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
