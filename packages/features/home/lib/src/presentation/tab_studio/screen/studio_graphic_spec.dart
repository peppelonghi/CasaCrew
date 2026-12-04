import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';

import '../../studio_shared/graphic_template_style.dart';
import '../../studio_shared/signature_edit.dart';
import '../uimodel/studio_enum_l10n.dart';
import '../uimodel/studio_state.dart';

/// Converte i dati dello Studio nella grafica da mostrare ed esportare.
/// Null se manca la foto o il template non è ancora disegnabile.
GraphicSpec? studioGraphicSpec(
  StudioData d, {
  GraphicTemplate? template,
  HomeLocalizations? l10n,
  GraphicCopy? copy,
}) {
  final cover = d.coverImageUrl;
  final t =
      template ?? d.templates.where((t) => t.id == d.templateId).firstOrNull;
  if (cover == null || t == null || !isTemplateRenderable(t)) return null;
  double? num(String v) => double.tryParse(v.replaceAll(',', '.'));
  final listingData = ListingData(
    title: d.title,
    contract: d.contract,
    city: d.city,
    area: d.area,
    price: num(d.price),
    pricePeriod: d.pricePeriod,
    sqm: num(d.sqm),
    rooms: int.tryParse(d.rooms),
    bathrooms: int.tryParse(d.baths),
    energy: d.energyClass,
    reference: d.referenceCode,
  );
  final post = d.propertyPost;
  return GraphicSpec(
    template: templateStyle(t),
    data: listingData,
    brand: d.draft.signature.toAgentBrand(),
    settings: GraphicSettings(
      format: d.graphicFormat,
      cropX: d.cropX,
      cropY: d.cropY,
      showPrice: d.showPrice,
      showFacts: d.showFacts,
    ),
    kind: DraftKind.property,
    post: post,
    photo: graphicImage(cover),
    badge: graphicBadgeFor(t),
    copy:
        copy ??
        (l10n != null
            ? listingData.toGraphicCopy(l10n, post, contract: d.contract)
            : const GraphicCopy()),
  );
}

/// Miniatura per la galleria: i dati attuali, oppure quelli demo se
/// l'immobile non ha ancora una foto. Null se il layout non è disegnabile.
GraphicSpec? studioTemplateThumbnail(
  StudioData d,
  GraphicTemplate template, {
  HomeLocalizations? l10n,
}) =>
    studioGraphicSpec(d, template: template, l10n: l10n) ??
    studioGraphicSpec(const StudioData(), template: template);
