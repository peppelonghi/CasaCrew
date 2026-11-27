import 'package:flutter_bloc/flutter_bloc.dart';

import '../base/ui_event.dart';

/// Contratto minimo che `BaseScreen` richiede a un ViewModel (implementato
/// da [BaseViewModel]).
abstract interface class ScreenViewModel<State, Event extends UiIntent>
    implements BlocBase<State> {
  /// Canale degli effetti one-shot (navigazione, dialog, snackbar).
  Stream<UiEffect> get uiEvents;

  /// Eventi di ciclo di vita (resume/pause) inoltrati da `BaseScreen`.
  void onCommonEvent(UiEvent event);
}
