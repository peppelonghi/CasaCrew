import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';

import '../uimodel/graphic_template_style.dart';
import '../uimodel/studio_state.dart';

/// Converte i dati dello Studio nella grafica da mostrare ed esportare.
/// Null se manca la foto o il template non è ancora disegnabile.
/// Firma, formato e post sono provvisori.
GraphicSpec? studioGraphicSpec(StudioData d, {GraphicTemplate? template}) {
  final cover = d.coverImageUrl;
  final t = template ?? d.templates.where((t) => t.id == d.templateId).firstOrNull;
  if (cover == null || t == null || !isTemplateRenderable(t)) return null;
  double? num(String v) => double.tryParse(v.replaceAll(',', '.'));
  return GraphicSpec(
    template: templateStyle(t),
    data: ListingData(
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
    ),
    brand: AgentBrand(
      name: d.brandName,
      role: d.brandRole,
      contact: d.brandContact,
      logo: d.logoUrl != null ? graphicImage(d.logoUrl!) : null,
      portrait: d.portraitUrl != null ? graphicImage(d.portraitUrl!) : null,
      logoOnDark: d.logoOnDark,
      portraitLayout: PortraitLayout(
        scale: d.portraitScale,
        x: d.portraitX,
        y: d.portraitY,
      ),
    ),
    settings: GraphicSettings(
      format: d.graphicFormat,
      cropX: d.cropX,
      cropY: d.cropY,
      showPrice: d.showPrice,
      showFacts: d.showFacts,
    ),
    post: PostSettings(
      kind: d.postKind,
      date: d.openHouseDate,
      start: d.openHouseStart,
      end: d.openHouseEnd,
      soldInDays: int.tryParse(d.soldInDays.trim()),
    ),
    photo: graphicImage(cover),
  );
}

/// Miniatura per la galleria: i dati attuali, oppure quelli demo se
/// l'immobile non ha ancora una foto. Null se il layout non è disegnabile.
GraphicSpec? studioTemplateThumbnail(StudioData d, GraphicTemplate template) =>
    studioGraphicSpec(d, template: template) ??
    studioGraphicSpec(
      const StudioData(
        title: 'Villa indipendente',
        city: 'Aci Castello',
        area: 'Scogliera',
        sqm: '180',
        rooms: '5',
        baths: '3',
        price: '420000',
        coverImageUrl: demoPropertyPhoto,
      ),
      template: template,
    );
