import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

sealed class PlatinottoChatIntent extends UiIntent {
  const PlatinottoChatIntent();
}

/// Carica squadra e immobili e osserva la conversazione del manager.
class InitPlatinottoChat extends PlatinottoChatIntent {
  const InitPlatinottoChat();
}

/// Il testo definitivo, scritto o dettato.
class PlatinottoSendRequested extends PlatinottoChatIntent {
  const PlatinottoSendRequested(this.text);

  final String text;
}

/// Una delle attività proposte da Platinotto.
class PlatinottoTaskSelected extends PlatinottoChatIntent {
  const PlatinottoTaskSelected(this.kind);

  final CrewTaskKind kind;
}

/// Uno degli immobili proposti da Platinotto.
class PlatinottoPropertySelected extends PlatinottoChatIntent {
  const PlatinottoPropertySelected(this.property);

  final PlatinottoProperty property;
}

class PlatinottoToneChanged extends PlatinottoChatIntent {
  const PlatinottoToneChanged(this.tone);

  final Character tone;
}

class PlatinottoSourceChanged extends PlatinottoChatIntent {
  const PlatinottoSourceChanged(this.source);

  final TextOrigin source;
}

/// «Prepara il testo».
class PlatinottoGenerateRequested extends PlatinottoChatIntent {
  const PlatinottoGenerateRequested();
}

/// «Rigenera»: rifà l'ultimo testo con gli stessi dati.
class PlatinottoRegenerateRequested extends PlatinottoChatIntent {
  const PlatinottoRegenerateRequested();
}

/// «Copia»: l'ultimo testo preparato negli appunti.
class PlatinottoCopyRequested extends PlatinottoChatIntent {
  const PlatinottoCopyRequested();
}

/// «Ricomincia»: nuova conversazione.
class PlatinottoRestartRequested extends PlatinottoChatIntent {
  const PlatinottoRestartRequested();
}

/// «Apri lo Studio» sulla bozza dell'immobile.
class PlatinottoOpenGraphicRequested extends PlatinottoChatIntent {
  const PlatinottoOpenGraphicRequested();
}

/// «Apri la grafica» del post su un argomento (tab Post).
class PlatinottoOpenTopicPostRequested extends PlatinottoChatIntent {
  const PlatinottoOpenTopicPostRequested();
}

/// «Usa come didascalia»: se la bozza ha già una didascalia si chiede prima
/// conferma ([PlatinottoConfirmReplaceCaptionEffect]).
class PlatinottoUseAsCaptionRequested extends PlatinottoChatIntent {
  const PlatinottoUseAsCaptionRequested();
}

/// Conferma della sostituzione della didascalia.
class PlatinottoUseAsCaptionConfirmed extends PlatinottoChatIntent {
  const PlatinottoUseAsCaptionConfirmed();
}

/// La View chiude il sheet e apre [draft] (Studio o Post).
class PlatinottoOpenDraftEffect extends UiEffect {
  const PlatinottoOpenDraftEffect(this.draft);

  final Draft draft;
}

/// La View chiede se sostituire la didascalia attuale.
class PlatinottoConfirmReplaceCaptionEffect extends UiEffect {
  const PlatinottoConfirmReplaceCaptionEffect();
}

/// La View scrive [text] negli appunti.
class PlatinottoCopyEffect extends UiEffect {
  const PlatinottoCopyEffect(this.text);

  final String text;
}
