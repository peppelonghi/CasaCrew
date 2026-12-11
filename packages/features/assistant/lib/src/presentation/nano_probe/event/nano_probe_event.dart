import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

import '../uimodel/nano_probe_state.dart';

sealed class NanoProbeIntent extends UiIntent {
  const NanoProbeIntent();
}

/// Dispositivo, stato di Nano e bozze immobile.
class InitNanoProbe extends NanoProbeIntent {
  const InitNanoProbe();
}

class NanoDownloadRequested extends NanoProbeIntent {
  const NanoDownloadRequested();
}

/// Ricontrolla lo stato di Nano (anche se il download lo fa Android).
class NanoStatusRefreshRequested extends NanoProbeIntent {
  const NanoStatusRefreshRequested();
}

class NanoPropertySelected extends NanoProbeIntent {
  const NanoPropertySelected(this.index);

  final int index;
}

/// Scheda «Testi immobile», «Post argomento» o «Frasi».
class NanoTabChanged extends NanoProbeIntent {
  const NanoTabChanged(this.tab);

  final NanoProbeTab tab;
}

/// Il tono dei testi (vale per Nano, modello e cloud, in tutte le schede).
class NanoToneChanged extends NanoProbeIntent {
  const NanoToneChanged(this.tone);

  final Character tone;
}

/// Apre o chiude il testo di una fonte.
class NanoPostToggled extends NanoProbeIntent {
  const NanoPostToggled(this.source);

  final NanoSource source;
}

/// L'attività scelta tra i testi su un immobile.
class NanoTaskChanged extends NanoProbeIntent {
  const NanoTaskChanged(this.kind);

  final CrewTaskKind kind;
}

/// Il nome del cliente, per le attività che lo chiedono.
class NanoClientNameChanged extends NanoProbeIntent {
  const NanoClientNameChanged(this.name);

  final String name;
}

/// Il testo scelto sull'immobile scelto: Nano, poi modello, poi Gemini cloud.
class NanoPostRequested extends NanoProbeIntent {
  const NanoPostRequested();
}

/// L'argomento del post (le 3 chip di Contenuti social).
class NanoTopicChanged extends NanoProbeIntent {
  const NanoTopicChanged(this.topic);

  final DraftTopic topic;
}

/// Di cosa parlare nel post su un argomento.
class NanoBriefChanged extends NanoProbeIntent {
  const NanoBriefChanged(this.brief);

  final String brief;
}

/// Post su un argomento: Nano, poi Gemini cloud (`write-topic-post`).
class NanoTopicPostRequested extends NanoProbeIntent {
  const NanoTopicPostRequested();
}

/// Apre o chiude il testo di una fonte nel post su un argomento.
class NanoTopicPostToggled extends NanoProbeIntent {
  const NanoTopicPostToggled(this.source);

  final NanoSource source;
}

/// Le frasi di prova con Nano (l'interprete locale è già calcolato).
class NanoClassifyRequested extends NanoProbeIntent {
  const NanoClassifyRequested();
}

class NanoProbeBackRequested extends NanoProbeIntent {
  const NanoProbeBackRequested();
}
