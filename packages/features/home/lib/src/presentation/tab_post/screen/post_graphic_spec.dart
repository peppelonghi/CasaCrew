import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';

import '../../studio_shared/graphic_l10n.dart';
import '../../studio_shared/graphic_template_style.dart';
import '../../studio_shared/signature_edit.dart';
import '../uimodel/post_state.dart';

/// Converte il post nella grafica editoriale da mostrare ed esportare.
/// La foto è facoltativa (senza, il colore d'accento). Null se il template
/// non è ancora disegnabile.
GraphicSpec? postGraphicSpec(
  PostData d, {
  GraphicTemplate? template,
  HomeLocalizations? l10n,
  GraphicCopy? copy,
}) {
  final cover = d.coverImageUrl;
  final t =
      template ?? d.templates.where((t) => t.id == d.templateId).firstOrNull;
  if (t == null || !isTemplateRenderable(t)) return null;
  return GraphicSpec(
    template: templateStyle(t),
    data: ListingData(title: d.title),
    brand: d.signature.toAgentBrand(),
    settings: GraphicSettings(
      format: d.graphicFormat,
      cropX: d.cropX,
      cropY: d.cropY,
      showPrice: false,
      showFacts: false,
    ),
    kind: DraftKind.topic,
    photo: cover != null ? graphicImage(cover) : null,
    copy:
        copy ??
        GraphicCopy(
          heading: l10n != null ? d.topic.label(l10n).toUpperCase() : '',
          body: d.body,
        ),
  );
}

/// Miniatura per la galleria: il post attuale. Null se il layout non è
/// disegnabile.
GraphicSpec? postTemplateThumbnail(
  PostData d,
  GraphicTemplate template, {
  HomeLocalizations? l10n,
}) =>
    postGraphicSpec(d, template: template, l10n: l10n);
