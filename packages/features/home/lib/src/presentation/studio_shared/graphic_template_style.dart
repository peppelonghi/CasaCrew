import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:flutter/painting.dart';

/// Template del repository → stile con cui disegnare la grafica.
TemplateStyle templateStyle(GraphicTemplate t) => TemplateStyle(
  layout: switch (t.layout) {
    GraphicTemplateLayout.firma => TemplateLayout.signature,
    GraphicTemplateLayout.fascia => TemplateLayout.band,
    GraphicTemplateLayout.classico => TemplateLayout.classic,
  },
  paper: _hex(t.paper),
  ink: _hex(t.ink),
  accent: _hex(t.accent),
  font: switch (t.fontPreset) {
    GraphicFontPreset.sans => GraphicFont.sans,
    GraphicFontPreset.serif => GraphicFont.serif,
    GraphicFontPreset.mono => GraphicFont.mono,
  },
  titleSize: t.titleSize.toDouble(),
);

/// Vero se l'app sa già disegnare il layout del template.
bool isTemplateRenderable(GraphicTemplate t) => isLayoutAvailable(templateStyle(t).layout);

Color _hex(String hex) => Color(int.parse('FF${hex.replaceFirst('#', '')}', radix: 16));
