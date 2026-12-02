import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter/painting.dart';

import '../../domain/models/graphic_spec.dart';
import '../../domain/models/graphic_template.dart';
import 'editorial_layout.dart';
import 'graphic_parts.dart';

/// Quale testo non sta nel template e formato scelti.
enum GraphicOverflow { title, body, signature }

/// Dimensione minima del titolo prima di dichiararlo troppo lungo
/// (come il ciclo `size>=36` della vecchia app).
const double graphicMinTitleSize = 36;

/// Lo spazio di un testo nel template: una sola fonte, usata sia per
/// disegnare sia per misurare.
class GraphicTextBox {
  const GraphicTextBox({
    required this.width,
    required this.fontSize,
    required this.maxLines,
    this.lineHeight = 1.0,
    this.linePixels,
    this.bold = false,
  });

  final double width;
  final double fontSize;
  final int maxLines;

  /// Interlinea in proporzione alla dimensione.
  final double lineHeight;

  /// Interlinea fissa in pixel (vince su [lineHeight]).
  final double? linePixels;
  final bool bold;

  TextStyle style(TemplateStyle template, [double? size]) {
    final s = size ?? fontSize;
    return graphicTextStyle(
      template,
      s,
      bold: bold,
      height: linePixels != null ? linePixels! / s : lineHeight,
    );
  }
}

/// Titolo e testo breve di un template.
class GraphicTextBoxes {
  const GraphicTextBoxes({required this.title, required this.body});
  final GraphicTextBox title;
  final GraphicTextBox body;
}

/// Le scatole dei testi di ogni layout.
GraphicTextBoxes graphicTextBoxes(
  TemplateStyle template, {
  required double canvasWidth,
  required bool hasPortrait,
}) {
  final base = template.titleSize;
  return switch (template.layout) {
    TemplateLayout.band => GraphicTextBoxes(
      title: GraphicTextBox(
        width: canvasWidth - 52 - (hasPortrait ? 320 : 52),
        fontSize: (base * .80).roundToDouble(),
        maxLines: 2,
        lineHeight: 1.06,
        bold: true,
      ),
      body: GraphicTextBox(
        width: canvasWidth - 52 - (hasPortrait ? 320 : 52),
        fontSize: 25,
        maxLines: 4,
        lineHeight: 1.3,
      ),
    ),
    TemplateLayout.signature => GraphicTextBoxes(
      title: GraphicTextBox(
        width: canvasWidth - 56 - (hasPortrait ? 320 : 56),
        fontSize: (base * .82).roundToDouble(),
        maxLines: 2,
        lineHeight: 1.08,
        bold: true,
      ),
      body: GraphicTextBox(
        width: canvasWidth - 56 - (hasPortrait ? 320 : 56),
        fontSize: 26,
        maxLines: 4,
        lineHeight: 1.3,
      ),
    ),
    TemplateLayout.classic => GraphicTextBoxes(
      title: GraphicTextBox(
        width: hasPortrait ? 335 : 760,
        fontSize: (base * .72).roundToDouble(),
        maxLines: 2,
        linePixels: 51,
        bold: true,
      ),
      body: GraphicTextBox(
        width: hasPortrait ? 335 : 760,
        fontSize: 25,
        maxLines: 4,
        lineHeight: 1.3,
      ),
    ),
  };
}

/// Il titolo dell'immobile come compare nella grafica (maiuscolo,
/// segnaposto se vuoto).
String graphicTitleText(String title) =>
    (title.isEmpty ? 'Il tuo immobile' : title).toUpperCase();

/// Risultato della misura: la dimensione del titolo da usare e, se c'è,
/// il testo che non sta.
class GraphicTextFit {
  const GraphicTextFit({required this.titleSize, this.overflow});
  final double titleSize;
  final GraphicOverflow? overflow;
}

bool _fits(String text, TextStyle style, GraphicTextBox box) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    maxLines: box.maxLines,
    textDirection: TextDirection.ltr,
    textScaler: TextScaler.noScaling,
  )..layout(maxWidth: box.width);
  final fits = !painter.didExceedMaxLines;
  painter.dispose();
  return fits;
}

/// Come la vecchia app: il titolo scende di dimensione fino a
/// [graphicMinTitleSize]; se non sta ancora, o se il testo breve supera le
/// sue righe, la grafica non va esportata.
GraphicTextFit fitGraphicText(
  TemplateStyle template,
  GraphicTextBoxes boxes, {
  required String title,
  String body = '',
}) {
  final box = boxes.title;
  final minSize = box.fontSize < graphicMinTitleSize
      ? box.fontSize
      : graphicMinTitleSize;
  double? titleSize;
  for (var size = box.fontSize; size >= minSize; size--) {
    if (_fits(title, box.style(template, size), box)) {
      titleSize = size;
      break;
    }
  }
  if (titleSize == null) {
    return GraphicTextFit(titleSize: minSize, overflow: GraphicOverflow.title);
  }
  final bodyFits =
      body.isEmpty || _fits(body, boxes.body.style(template), boxes.body);
  return GraphicTextFit(
    titleSize: titleSize,
    overflow: bodyFits ? null : GraphicOverflow.body,
  );
}

/// La misura dei testi di [spec], con le stesse regole con cui si disegna:
/// scatole del template per un immobile, impaginazione editoriale per un
/// argomento. Va chiamata con i font già caricati (`GraphicFonts.ensureLoaded`).
GraphicTextFit graphicTextFit(GraphicSpec spec) {
  if (spec.kind == DraftKind.topic) {
    final measure = measureEditorial(spec);
    return GraphicTextFit(
      titleSize: measure.layout.titleSize,
      overflow: switch (measure.overflow) {
        null => null,
        EditorialOverflow.text => GraphicOverflow.title,
        EditorialOverflow.signature => GraphicOverflow.signature,
      },
    );
  }
  return fitGraphicText(
    spec.template,
    graphicTextBoxes(
      spec.template,
      canvasWidth: spec.settings.format.size.width,
      hasPortrait: spec.brand.portrait != null,
    ),
    title: graphicTitleText(spec.data.title),
  );
}
