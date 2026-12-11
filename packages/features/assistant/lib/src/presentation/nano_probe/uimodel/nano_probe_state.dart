import 'package:casacrew_domain/casacrew_domain.dart';

import 'package:casacrew_on_device_ai/casacrew_on_device_ai.dart';
import '../../../domain/domain.dart';

/// «Testi immobile» (i 9 testi di `write-property-text`), «Post argomento»
/// (`write-topic-post`) e «Frasi» (cosa capisce Platinotto).
enum NanoProbeTab { post, topicPost, sentences }

/// Le fonti a confronto, nell'ordine in cui si mostrano. Il post su un
/// argomento non ha il modello: solo Nano e cloud.
enum NanoSource { nano, template, cloud }

/// Il risultato di una fonte nella prova post.
class NanoPostOutput {
  const NanoPostOutput({
    required this.text,
    required this.elapsed,
    this.note,
  });

  final String text;
  final Duration elapsed;

  /// Errore, o «ripiego al modello» se il cloud non ha risposto.
  final String? note;
}

/// Una frase della prova: l'interprete locale e, se c'è, Nano.
class NanoClassRow {
  const NanoClassRow({
    required this.sentence,
    required this.local,
    this.nano,
    this.elapsed,
    this.error,
  });

  final String sentence;

  /// Etichetta dell'interprete locale (es. `socialPost`, `non capito`).
  final String local;
  final String? nano;
  final Duration? elapsed;
  final String? error;

  bool get localUnderstood => local != 'non capito';
  bool get agrees => nano == local;
}

/// Come sta andando il download del modello.
class NanoDownload {
  const NanoDownload({
    required this.phase,
    required this.startedAt,
    required this.updatedAt,
    this.bytes = 0,
    this.error,
  });

  final OnDeviceDownloadPhase phase;

  /// Byte scaricati finora.
  final int bytes;
  final DateTime startedAt;

  /// L'ultimo evento ricevuto: se non cambia per molto, è fermo.
  final DateTime updatedAt;
  final String? error;

  bool get isRunning =>
      phase == OnDeviceDownloadPhase.started || phase == OnDeviceDownloadPhase.progress;
}

class NanoProbeData {
  const NanoProbeData({
    this.device,
    this.status,
    this.download,
    this.isCheckingStatus = false,
    this.tab = NanoProbeTab.post,
    this.properties = const [],
    this.selected = 0,
    this.tone = Character.brilliant,
    this.kind = CrewTaskKind.socialPost,
    this.clientName = '',
    this.posts = const {},
    this.expanded = const {},
    this.topic = DraftTopic.curiosita,
    this.brief = '',
    this.topicPosts = const {},
    this.topicExpanded = const {},
    this.rows = const [],
    this.isWorking = false,
  });

  final OnDeviceInfo? device;
  final OnDeviceStatus? status;

  /// Il download avviato da qui, se c'è.
  final NanoDownload? download;
  final bool isCheckingStatus;
  final NanoProbeTab tab;
  final List<PlatinottoProperty> properties;
  final int selected;

  /// Il tono dei testi: parte dal carattere del membro Marketing.
  final Character tone;

  /// Il testo su un immobile da provare (uno dei 9 del Team e della grafica).
  final CrewTaskKind kind;

  /// Il nome del cliente, per le attività che lo chiedono.
  final String clientName;

  /// I risultati per fonte; manca la fonte non ancora generata.
  final Map<NanoSource, NanoPostOutput> posts;

  /// Le fonti con il testo aperto.
  final Set<NanoSource> expanded;
  final List<NanoClassRow> rows;
  final bool isWorking;

  /// Post su un argomento: argomento, di cosa parlare, risultati per fonte
  /// (Nano e cloud) e fonti con il testo aperto.
  final DraftTopic topic;
  final String brief;
  final Map<NanoSource, NanoPostOutput> topicPosts;
  final Set<NanoSource> topicExpanded;

  bool get canWriteTopicPost =>
      brief.trim().isNotEmpty && brief.trim().length <= 500;

  bool get canUseNano => status == OnDeviceStatus.available;

  PlatinottoProperty? get property =>
      selected < properties.length ? properties[selected] : null;

  /// Perché Nano non si può usare, oppure `null` se si può.
  String? get nanoUnavailableReason => switch (status) {
    OnDeviceStatus.available => null,
    null => 'controllo in corso',
    OnDeviceStatus.downloadable => 'da scaricare',
    OnDeviceStatus.downloading => 'download in corso',
    OnDeviceStatus.unsupported => 'solo su Android',
    OnDeviceStatus.unavailable =>
      device?.isEmulator == true
          ? 'non c\'è sull\'emulatore'
          : 'questo telefono non è supportato',
  };

  NanoProbeData copyWith({
    OnDeviceInfo? device,
    OnDeviceStatus? status,
    NanoDownload? Function()? download,
    bool? isCheckingStatus,
    NanoProbeTab? tab,
    List<PlatinottoProperty>? properties,
    int? selected,
    Character? tone,
    CrewTaskKind? kind,
    String? clientName,
    Map<NanoSource, NanoPostOutput>? posts,
    Set<NanoSource>? expanded,
    List<NanoClassRow>? rows,
    bool? isWorking,
    DraftTopic? topic,
    String? brief,
    Map<NanoSource, NanoPostOutput>? topicPosts,
    Set<NanoSource>? topicExpanded,
  }) => NanoProbeData(
    device: device ?? this.device,
    status: status ?? this.status,
    download: download != null ? download() : this.download,
    isCheckingStatus: isCheckingStatus ?? this.isCheckingStatus,
    tab: tab ?? this.tab,
    properties: properties ?? this.properties,
    selected: selected ?? this.selected,
    tone: tone ?? this.tone,
    kind: kind ?? this.kind,
    clientName: clientName ?? this.clientName,
    posts: posts ?? this.posts,
    expanded: expanded ?? this.expanded,
    rows: rows ?? this.rows,
    isWorking: isWorking ?? this.isWorking,
    topic: topic ?? this.topic,
    brief: brief ?? this.brief,
    topicPosts: topicPosts ?? this.topicPosts,
    topicExpanded: topicExpanded ?? this.topicExpanded,
  );
}
