import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';

/// Sorgente dei template grafici.
abstract class GraphicTemplateRemoteClient {
  Future<List<GraphicTemplate>> getTemplates();
}

/// Per ora restituisce i template statici (gli stessi del seed Supabase più
/// il classico). Passando a Supabase cambia solo questa classe: leggerà la
/// tabella `templates`.
@LazySingleton(as: GraphicTemplateRemoteClient)
class GraphicTemplateRemoteClientImpl implements GraphicTemplateRemoteClient {
  static const _static = <GraphicTemplate>[
    GraphicTemplate(
      id: 'classico',
      name: 'Classico',
      description: 'Foto a tutta larghezza, fascia colorata e ritratto sovrapposto.',
      layout: GraphicTemplateLayout.classico,
      paper: '#051b50',
      ink: '#ffffff',
      accent: '#e5231f',
      fontPreset: GraphicFontPreset.sans,
      titleSize: 68,
    ),
    GraphicTemplate(
      id: 'firma',
      name: 'Firma',
      description: 'Bianco, titolo deciso, firma ampia.',
      layout: GraphicTemplateLayout.firma,
      paper: '#ffffff',
      ink: '#162434',
      accent: '#e52529',
      fontPreset: GraphicFontPreset.sans,
      titleSize: 68,
    ),
    GraphicTemplate(
      id: 'notte',
      name: 'Notte',
      description: 'Fondo scuro e accenti lime.',
      layout: GraphicTemplateLayout.fascia,
      paper: '#121619',
      ink: '#f5f5f2',
      accent: '#d1ebb0',
      fontPreset: GraphicFontPreset.sans,
      titleSize: 68,
    ),
    GraphicTemplate(
      id: 'editorial',
      name: 'Editorial',
      description: 'Titoli serif e una fascia colorata.',
      layout: GraphicTemplateLayout.fascia,
      paper: '#faf8f4',
      ink: '#212e3b',
      accent: '#9d353e',
      fontPreset: GraphicFontPreset.serif,
      titleSize: 64,
    ),
  ];

  @override
  Future<List<GraphicTemplate>> getTemplates() async => _static;
}
