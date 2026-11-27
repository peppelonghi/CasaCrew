/// Marker comune per input e output one-shot dei ViewModel.
abstract class UiEvent {
  const UiEvent();
}

/// Input dell'utente o del sistema elaborato dal ViewModel.
abstract class UiIntent extends UiEvent {
  const UiIntent();
}

/// Comando transitorio prodotto dal ViewModel e consumato dalla UI.
abstract class UiEffect extends UiEvent {
  const UiEffect();
}
