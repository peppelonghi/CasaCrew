/// Grafiche dello Studio: template, anteprima ed export PNG.
///
/// Sta fuori dalle feature perché i template hanno colori, font e misure
/// propri dell'immagine esportata (vietati nelle feature dal test di
/// architettura).
library;

export 'package:casacrew_common/casacrew_common.dart'
    show ListingContract, PricePeriod;
export 'package:casacrew_domain/casacrew_domain.dart'
    show NewListingPost, OpenHousePost, PropertyPost, SoldPost;

export 'src/data/export/graphic_exporter.dart';
export 'src/data/font/graphic_fonts.dart';
export 'src/data/image/graphic_images.dart';
export 'src/domain/models/agent_brand.dart';
export 'src/domain/models/graphic_copy.dart';
export 'src/domain/models/graphic_export_format.dart';
export 'src/domain/models/graphic_format.dart';
export 'src/domain/models/graphic_settings.dart';
export 'src/domain/models/graphic_spec.dart';
export 'src/domain/models/graphic_template.dart';
export 'src/domain/models/listing_data.dart';
export 'src/domain/models/listing_formatting.dart';
export 'src/presentation/canvas/graphic_canvas.dart';
export 'src/presentation/canvas/graphic_image_thumbnail.dart';
export 'src/presentation/canvas/graphic_logo_preview.dart';
export 'src/presentation/templates/graphic_text_fit.dart'
    show GraphicOverflow, GraphicTextFit, graphicTextFit;
export 'src/presentation/templates/editorial_layout.dart'
    show EditorialMetrics, EditorialOverflow, measureEditorial;
