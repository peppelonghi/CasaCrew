import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../graphic_models.dart';
import '../graphic_template.dart';
import 'graphic_parts.dart';

/// Layout "Fascia": foto a tutta pagina con fascia inferiore ad alto contrasto.
class FasciaGraphic extends StatelessWidget {
  const FasciaGraphic({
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
  final ImageProvider? badge;

  @override
  Widget build(BuildContext context) {
    final size = settings.format.size;
    final bandHeight = math.min(440.0, size.height * .34);
    final p = post;
    final heading =
        p?.heading ??
        'IN ${data.contract == ListingContract.vendita ? 'VENDITA' : 'AFFITTO'}';
    final showPrice = settings.showPrice && p?.kind != PostKind.venduto;
    final price = showPrice ? formatPrice(data) : '';
    final facts = settings.showFacts ? listingFacts(data) : const <String>[];
    final hasPortrait = brand.portrait != null;
    final titleSize = (template.titleSize * .80).roundToDouble();

    final location = [
      if (data.area.isNotEmpty) data.area,
      if (data.city.isNotEmpty) data.city,
    ].join(' · ');

    return graphicCanvasShell(
      size: size,
      background: template.paper,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(
            child: Image(
              image: photo,
              fit: BoxFit.cover,
              alignment: settings.photoAlignment,
              filterQuality: FilterQuality.high,
            ),
          ),
          Positioned(
            top: 44,
            left: 48,
            right: 48,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  color: template.accent,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FitLine(
                        heading,
                        graphicTextStyle(
                          template,
                          28,
                          color: const Color(0xFFFFFFFF),
                          bold: true,
                        ),
                      ),
                      if (p != null && p.detail.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        FitLine(
                          p.detail,
                          graphicTextStyle(
                            template,
                            20,
                            color: const Color(0xFFFFFFFF),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Spacer(),
                if (brand.logo != null)
                  Container(
                    width: 240,
                    height: 76,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    color: template.paper.withValues(alpha: 0.9),
                    child: Image(image: brand.logo!, fit: BoxFit.contain),
                  ),
              ],
            ),
          ),
          if (badge != null)
            Positioned(
              left: 28,
              bottom: bandHeight + 20,
              width: 176,
              height: 176,
              child: Image(
                image: badge!,
                fit: BoxFit.contain,
                alignment: Alignment.bottomLeft,
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: bandHeight,
            child: Container(
              decoration: BoxDecoration(
                color: template.paper,
                border: Border(
                  top: BorderSide(color: template.accent, width: 6),
                ),
              ),
              padding: EdgeInsets.fromLTRB(
                52,
                30,
                hasPortrait ? 320 : 52,
                32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (data.title.isEmpty ? 'Il tuo immobile' : data.title)
                        .toUpperCase(),
                    style: graphicTextStyle(
                      template,
                      titleSize,
                      bold: true,
                      height: 1.06,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (location.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    FitLine(
                      location,
                      graphicTextStyle(template, 26, bold: true),
                    ),
                  ],
                  const Spacer(),
                  if (facts.isNotEmpty || price.isNotEmpty)
                    Row(
                      children: [
                        if (facts.isNotEmpty)
                          Expanded(
                            child: FitLine(
                              facts.join('  ·  '),
                              graphicTextStyle(template, 24),
                            ),
                          ),
                        if (price.isNotEmpty) ...[
                          if (facts.isNotEmpty) const SizedBox(width: 20),
                          FitLine(
                            price,
                            graphicTextStyle(
                              template,
                              34,
                              color: template.accent,
                              bold: true,
                            ),
                            alignment: Alignment.centerRight,
                          ),
                        ],
                      ],
                    ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: FitLine(
                          [
                            if (brand.name.isNotEmpty) brand.name,
                            if (brand.role.isNotEmpty) brand.role,
                            if (brand.contact.isNotEmpty) brand.contact,
                          ].join('  ·  '),
                          graphicTextStyle(template, 22),
                        ),
                      ),
                      if (data.reference.isNotEmpty) ...[
                        const SizedBox(width: 16),
                        FitLine(
                          'RIF. ${data.reference}',
                          graphicTextStyle(template, 20),
                          alignment: Alignment.centerRight,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (hasPortrait)
            PortraitBox(
              image: brand.portrait!,
              layout: brand.portraitLayout,
              box: Rect.fromLTWH(
                size.width - 300,
                size.height - bandHeight - 50,
                250,
                bandHeight + 50,
              ),
            ),
        ],
      ),
    );
  }
}
