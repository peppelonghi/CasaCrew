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

/// Scheda «Post» o «Frasi».
class NanoTabChanged extends NanoProbeIntent {
  const NanoTabChanged(this.tab);

  final NanoProbeTab tab;
}

/// Il tono del post (vale per Nano, modello e cloud).
class NanoToneChanged extends NanoProbeIntent {
  const NanoToneChanged(this.tone);

  final Character tone;
}

/// Apre o chiude il testo di una fonte.
class NanoPostToggled extends NanoProbeIntent {
  const NanoPostToggled(this.source);

  final NanoSource source;
}

/// Post social dell'immobile scelto: Nano, poi modello, poi Gemini cloud.
class NanoPostRequested extends NanoProbeIntent {
  const NanoPostRequested();
}

/// Le frasi di prova con Nano (l'interprete locale è già calcolato).
class NanoClassifyRequested extends NanoProbeIntent {
  const NanoClassifyRequested();
}

class NanoProbeBackRequested extends NanoProbeIntent {
  const NanoProbeBackRequested();
}
