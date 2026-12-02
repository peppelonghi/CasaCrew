import 'package:flutter/painting.dart';

import '../../domain/models/graphic_spec.dart';
import '../../domain/models/graphic_template.dart';
import 'graphic_parts.dart';

/// Misure di `drawEditorial` della vecchia app (`lib/editorial-canvas.ts`):
/// le grafiche dei post su un argomento.
abstract final class EditorialMetrics {
  static const double margin = 64;
  static const double portraitWidth = 388;
  static const double minTitleSize = 36;
  static const int maxTitleRows = 4;
  static const int maxBodyRows = 8;
  static const int maxSignatureRows = 4;
  static const double titleLeading = 1.08;
  static const double bodyLeading = 1.3;
  static const double signatureLeading = 1.25;
  static const double maxSignatureSize = 30;
  static const double minSignatureSize = 22;
}

/// Dove si rompe l'impaginazione editoriale.
enum EditorialOverflow { text, signature }

/// Le righe già spezzate e le dimensioni scelte, pronte da disegnare.
class EditorialLayout {
  const EditorialLayout({
    required this.header,
    required this.top,
    required this.textWidth,
    required this.titleY,
    required this.titleRows,
    required this.titleSize,
    required this.bodyRows,
    required this.bodySize,
    required this.signatureRows,
    required this.signatureSize,
    required this.signatureY,
  });

  final double header;
  final double top;
  final double textWidth;
  final double titleY;
  final List<String> titleRows;
  final double titleSize;
  final List<String> bodyRows;
  final double bodySize;
  final List<String> signatureRows;
  final double signatureSize;
  final double signatureY;

  double get bodyY =>
      titleY +
      titleRows.length * titleSize * EditorialMetrics.titleLeading +
      (titleRows.isNotEmpty && bodyRows.isNotEmpty ? 24 : 0);
}

/// Esito della misura: il layout da disegnare e, se c'è, cosa non sta.
/// Con [overflow] il layout è quello alla dimensione minima, righe tagliate:
/// serve solo all'anteprima, l'export è bloccato.
class EditorialMeasure {
  const EditorialMeasure(this.layout, [this.overflow]);

  final EditorialLayout layout;
  final EditorialOverflow? overflow;
}

/// La firma del post: il testo libero, come `editorial.signature`.
String editorialSignatureText(GraphicSpec spec) => spec.brand.signatureText;

double _width(String text, TextStyle style) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
    textScaler: TextScaler.noScaling,
    maxLines: 1,
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}

/// `rows` della vecchia app: a capo parola per parola; null se una parola
/// da sola non sta nella larghezza.
List<String>? editorialRows(String text, double width, TextStyle style) {
  final result = <String>[];
  for (final paragraph in text.trim().split('\n')) {
    var line = '';
    for (final word in paragraph.trim().split(RegExp(r'\s+'))) {
      if (word.isEmpty) continue;
      if (_width(word, style) > width) return null;
      final next = line.isEmpty ? word : '$line $word';
      if (line.isNotEmpty && _width(next, style) > width) {
        result.add(line);
        line = word;
      } else {
        line = next;
      }
    }
    if (line.isNotEmpty) result.add(line);
  }
  return result;
}

TextStyle editorialStyle(TemplateStyle t, double size, {bool bold = false}) =>
    graphicTextStyle(t, size, bold: bold);

/// Impagina [spec] come la vecchia app. Va chiamata con i font caricati.
EditorialMeasure measureEditorial(GraphicSpec spec) {
  final t = spec.template;
  final size = spec.settings.format.size;
  final w = size.width, h = size.height;
  const m = EditorialMetrics.margin;
  final classic = t.layout == TemplateLayout.classic;
  final band = t.layout == TemplateLayout.band;
  final header = band ? 0.0 : (classic ? 128.0 : 104.0);
  final top = (h * (band ? .42 : classic ? .43 : .44)).roundToDouble();
  final portraitX = w - EditorialMetrics.portraitWidth - 12;
  final textW = spec.brand.portrait != null ? portraitX - m - 32 : w - m * 2;
  final titleY = top + (band ? 111 : 42);

  List<String>? signatureRows;
  var signatureSize = EditorialMetrics.maxSignatureSize;
  final signature = editorialSignatureText(spec);
  for (; signatureSize >= EditorialMetrics.minSignatureSize; signatureSize--) {
    final rows = editorialRows(
      signature,
      textW,
      editorialStyle(t, signatureSize, bold: true),
    );
    if (rows != null && rows.length <= EditorialMetrics.maxSignatureRows) {
      signatureRows = rows;
      break;
    }
  }
  EditorialOverflow? overflow;
  if (signatureRows == null) {
    overflow = EditorialOverflow.signature;
    signatureSize = EditorialMetrics.minSignatureSize;
    signatureRows = _cut(
      editorialRows(
        signature,
        textW,
        editorialStyle(t, signatureSize, bold: true),
      ),
      EditorialMetrics.maxSignatureRows,
    );
  }
  final signatureH =
      signatureRows.length * signatureSize * EditorialMetrics.signatureLeading;
  final signatureY = h - m - signatureH;
  final textBottom = signatureRows.isNotEmpty ? signatureY - 45 : h - m;

  final title = spec.data.title.toUpperCase();
  for (
    var titleSize = t.titleSize;
    titleSize >= EditorialMetrics.minTitleSize;
    titleSize--
  ) {
    final bodySize = (titleSize * .5).roundToDouble().clamp(24.0, 31.0);
    final titleRows = editorialRows(
      title,
      textW,
      editorialStyle(t, titleSize, bold: true),
    );
    final bodyRows = editorialRows(
      spec.copy.body,
      textW,
      editorialStyle(t, bodySize),
    );
    if (titleRows == null ||
        bodyRows == null ||
        titleRows.length > EditorialMetrics.maxTitleRows ||
        bodyRows.length > EditorialMetrics.maxBodyRows) {
      continue;
    }
    final height =
        titleRows.length * titleSize * EditorialMetrics.titleLeading +
        (titleRows.isNotEmpty && bodyRows.isNotEmpty ? 24 : 0) +
        bodyRows.length * bodySize * EditorialMetrics.bodyLeading;
    if (titleY + height <= textBottom) {
      return EditorialMeasure(
        EditorialLayout(
          header: header,
          top: top,
          textWidth: textW,
          titleY: titleY,
          titleRows: titleRows,
          titleSize: titleSize,
          bodyRows: bodyRows,
          bodySize: bodySize,
          signatureRows: signatureRows,
          signatureSize: signatureSize,
          signatureY: signatureY,
        ),
        overflow,
      );
    }
  }
  const titleSize = EditorialMetrics.minTitleSize;
  final bodySize = (titleSize * .5).roundToDouble().clamp(24.0, 31.0);
  return EditorialMeasure(
    EditorialLayout(
      header: header,
      top: top,
      textWidth: textW,
      titleY: titleY,
      titleRows: _cut(
        editorialRows(title, textW, editorialStyle(t, titleSize, bold: true)),
        EditorialMetrics.maxTitleRows,
      ),
      titleSize: titleSize,
      bodyRows: _cut(
        editorialRows(spec.copy.body, textW, editorialStyle(t, bodySize)),
        EditorialMetrics.maxBodyRows,
      ),
      bodySize: bodySize,
      signatureRows: signatureRows,
      signatureSize: signatureSize,
      signatureY: signatureY,
    ),
    overflow ?? EditorialOverflow.text,
  );
}

/// Righe per l'anteprima di un testo che non sta: al massimo [max].
List<String> _cut(List<String>? rows, int max) =>
    (rows ?? const []).take(max).toList();
