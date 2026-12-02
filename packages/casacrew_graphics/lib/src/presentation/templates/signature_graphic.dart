import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter/widgets.dart';

import '../../domain/models/agent_brand.dart';
import '../../domain/models/graphic_copy.dart';
import '../../domain/models/graphic_settings.dart';
import '../../domain/models/graphic_template.dart';
import '../../domain/models/listing_data.dart';
import '../theme/graphic_theme.dart';
import 'graphic_parts.dart';
import 'graphic_text_fit.dart';

/// Signature layout: clean background, bold title, and wide agent signature.
class SignatureGraphic extends StatelessWidget {
  const SignatureGraphic({
    super.key,
    required this.template,
    required this.data,
    required this.brand,
    required this.settings,
    required this.photo,
    this.post,
    this.badge,
    this.copy = const GraphicCopy(),
  });

  final TemplateStyle template;
  final ListingData data;
  final AgentBrand brand;
  final GraphicSettings settings;
  final ImageProvider photo;
  final PropertyPost? post;
  final ImageProvider? badge;
  final GraphicCopy copy;

  @override
  Widget build(BuildContext context) {
    final size = settings.format.size;
    final theme = GraphicTheme.fromStyle(template);
    final p = post;
    final heading = copy.heading;
    // Un argomento non ha prezzo né dati dell'immobile.
    final showPrice = settings.showPrice && p is! SoldPost;
    final price = showPrice ? copy.formattedPrice : '';
    final facts = settings.showFacts
        ? copy.facts
        : const <String>[];
    final hasPortrait = brand.portrait != null;
    final boxes = graphicTextBoxes(
      template,
      canvasWidth: size.width,
      hasPortrait: hasPortrait,
    );
    final titleText = graphicTitleText(data.title);
    final fit = fitGraphicText(
      template,
      boxes,
      title: titleText,
    );

    final topBar = Padding(
      padding: const EdgeInsets.fromLTRB(56, 48, 56, 28),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 300,
            height: 76,
            child: Align(
              alignment: Alignment.centerLeft,
              child: brand.logo != null
                  ? Image(image: brand.logo!, fit: BoxFit.contain)
                  : FitLine(
                      brand.name.isEmpty
                          ? 'IL TUO LOGO'
                          : brand.name.toUpperCase(),
                      graphicTextStyle(template, 28, bold: true),
                    ),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
            color: template.accent,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                FitLine(
                  heading,
                  theme.textStyle(28, color: theme.onAccent, bold: true),
                  alignment: Alignment.centerRight,
                ),
                if (copy.openHouseDetail.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  FitLine(
                    copy.openHouseDetail,
                    theme.textStyle(20, color: theme.onAccent),
                    alignment: Alignment.centerRight,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    final photoFrame = Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 56),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image(
              image: photo,
              fit: BoxFit.cover,
              alignment: settings.photoAlignment,
              filterQuality: FilterQuality.high,
            ),
            if (badge != null)
              Positioned(
                left: 20,
                bottom: 20,
                width: 170,
                height: 170,
                child: Image(
                  image: badge!,
                  fit: BoxFit.contain,
                  alignment: Alignment.bottomLeft,
                ),
              ),
          ],
        ),
      ),
    );

    final location = [
      if (data.area.isNotEmpty) data.area,
      if (data.city.isNotEmpty) data.city,
    ].join(' · ');

    final footer = Padding(
      padding: EdgeInsets.fromLTRB(56, 32, hasPortrait ? 320 : 56, 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titleText,
            style: boxes.title.style(template, fit.titleSize),
            maxLines: boxes.title.maxLines,
            overflow: TextOverflow.ellipsis,
          ),
          if (location.isNotEmpty) ...[
            const SizedBox(height: 10),
            FitLine(location, graphicTextStyle(template, 28, bold: true)),
          ],
          if (facts.isNotEmpty || price.isNotEmpty) ...[
            const SizedBox(height: 18),
            Row(
              children: [
                if (facts.isNotEmpty)
                  Expanded(
                    child: FitLine(
                      facts.join('  ·  '),
                      graphicTextStyle(template, 25),
                    ),
                  ),
                if (price.isNotEmpty) ...[
                  if (facts.isNotEmpty) const SizedBox(width: 24),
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
          ],
          const SizedBox(height: 22),
          Container(height: 3, color: template.accent),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (brand.name.isNotEmpty)
                      FitLine(
                        brand.name,
                        graphicTextStyle(template, 30, bold: true),
                      ),
                    if (brand.role.isNotEmpty || brand.contact.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      FitLine(
                        [
                          if (brand.role.isNotEmpty) brand.role,
                          if (brand.contact.isNotEmpty) brand.contact,
                        ].join('  ·  '),
                        graphicTextStyle(template, 22),
                      ),
                    ],
                  ],
                ),
              ),
              if (data.reference.isNotEmpty) ...[
                const SizedBox(width: 20),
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
    );

    return graphicCanvasShell(
      size: size,
      background: template.paper,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [topBar, photoFrame, footer],
            ),
          ),
          if (hasPortrait)
            PortraitBox(
              image: brand.portrait!,
              layout: brand.portraitLayout,
              box: Rect.fromLTWH(size.width - 300, size.height - 320, 250, 320),
            ),
        ],
      ),
    );
  }
}
