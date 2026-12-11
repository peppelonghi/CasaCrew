import 'package:casacrew_domain/casacrew_domain.dart';

import 'package:casacrew_on_device_ai/casacrew_on_device_ai.dart';
import '../../../domain/domain.dart';

enum NanoProbeTab { post, sentences }

/// Le tre fonti del post, nell'ordine in cui si mostrano.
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
    this.posts = const {},
    this.expanded = const {},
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

  /// Il tono del post: parte dal carattere del membro Marketing.
  final Character tone;

  /// I risultati per fonte; manca la fonte non ancora generata.
  final Map<NanoSource, NanoPostOutput> posts;

  /// Le fonti con il testo aperto.
  final Set<NanoSource> expanded;
  final List<NanoClassRow> rows;
  final bool isWorking;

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
    Map<NanoSource, NanoPostOutput>? posts,
    Set<NanoSource>? expanded,
    List<NanoClassRow>? rows,
    bool? isWorking,
  }) => NanoProbeData(
    device: device ?? this.device,
    status: status ?? this.status,
    download: download != null ? download() : this.download,
    isCheckingStatus: isCheckingStatus ?? this.isCheckingStatus,
    tab: tab ?? this.tab,
    properties: properties ?? this.properties,
    selected: selected ?? this.selected,
    tone: tone ?? this.tone,
    posts: posts ?? this.posts,
    expanded: expanded ?? this.expanded,
    rows: rows ?? this.rows,
    isWorking: isWorking ?? this.isWorking,
  );
}
