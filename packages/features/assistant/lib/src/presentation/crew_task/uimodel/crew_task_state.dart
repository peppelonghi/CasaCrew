import 'package:casacrew_domain/casacrew_domain.dart';
import '../../../domain/domain.dart';

/// Stato della lista degli immobili: senza immobili non si può preparare il
/// testo.
enum CrewTaskPropertiesStatus { loading, empty, list, error }

/// Un immobile tra cui scegliere: la bozza da cui viene e i suoi dati.
class CrewTaskProperty {
  const CrewTaskProperty({required this.draftId, required this.property});

  final String draftId;
  final PropertySubject property;
}

/// Lo stato della schermata Attività: input del comando (immobile, cliente,
/// tono) e risultato.
///
/// Con questi dati il ViewModel costruisce il [CrewTask] con [CrewTask.of].
class CrewTaskData {
  const CrewTaskData({
    this.kind,
    this.member,
    this.propertiesStatus = CrewTaskPropertiesStatus.loading,
    this.properties = const [],
    this.selectedProperty = 0,
    this.clientName = '',
    this.clientError = false,
    this.tone = Character.empathetic,
    this.source = TextOrigin.template,
    this.isGenerating = false,
    this.result,
    this.textRevision = 0,
  });

  final CrewTaskKind? kind;

  /// Il membro con cui si prepara il testo: dà il tono di partenza.
  final CrewMember? member;

  final CrewTaskPropertiesStatus propertiesStatus;

  /// Gli immobili delle bozze, dal più recente.
  final List<CrewTaskProperty> properties;
  final int selectedProperty;

  final String clientName;

  /// Il nome del cliente serve ma manca.
  final bool clientError;

  final Character tone;

  /// Chi deve scrivere il testo, scelto dal consulente. Parte da modello:
  /// gratis e immediato.
  final TextOrigin source;
  final bool isGenerating;

  /// L'ultimo testo preparato, con le modifiche a mano.
  final GeneratedText? result;

  /// Cresce a ogni nuovo testo preparato: la View riallinea il campo.
  final int textRevision;

  /// Le attività rivolte a un cliente chiedono il suo nome.
  bool get needsClient => kind?.needsClient ?? false;

  /// L'AI era stata scelta ma il testo è da modello: l'AI non ha risposto.
  bool get aiFellBack =>
      source == TextOrigin.ai && result?.origin == TextOrigin.template;

  bool get canGenerate =>
      propertiesStatus == CrewTaskPropertiesStatus.list && !isGenerating;

  CrewTaskData copyWith({
    CrewTaskKind? kind,
    CrewMember? member,
    CrewTaskPropertiesStatus? propertiesStatus,
    List<CrewTaskProperty>? properties,
    int? selectedProperty,
    String? clientName,
    bool? clientError,
    Character? tone,
    TextOrigin? source,
    bool? isGenerating,
    GeneratedText? result,
    int? textRevision,
  }) => CrewTaskData(
    kind: kind ?? this.kind,
    member: member ?? this.member,
    propertiesStatus: propertiesStatus ?? this.propertiesStatus,
    properties: properties ?? this.properties,
    selectedProperty: selectedProperty ?? this.selectedProperty,
    clientName: clientName ?? this.clientName,
    clientError: clientError ?? this.clientError,
    tone: tone ?? this.tone,
    source: source ?? this.source,
    isGenerating: isGenerating ?? this.isGenerating,
    result: result ?? this.result,
    textRevision: textRevision ?? this.textRevision,
  );
}
