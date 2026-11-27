import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Stato della modalità tema corrente.
@immutable
class ThemeState {
  const ThemeState({required this.mode});

  final ThemeMode mode;

  @override
  bool operator ==(Object other) => other is ThemeState && other.mode == mode;

  @override
  int get hashCode => mode.hashCode;
}

sealed class ThemeEvent {
  const ThemeEvent();
}

/// Seleziona una nuova modalità tema.
final class ThemeModeSelected extends ThemeEvent {
  const ThemeModeSelected(this.mode);

  final ThemeMode mode;
}

/// Espone la `ThemeMode` attiva.
///
/// In memoria nel template: per persistere la scelta aggiungi un
/// `PreferencesRepository` (domain + data + local), leggi il valore iniziale
/// nel costruttore e ascolta il suo stream con `emit.forEach`.
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc({ThemeMode initial = ThemeMode.system})
    : super(ThemeState(mode: initial)) {
    on<ThemeModeSelected>((event, emit) => emit(ThemeState(mode: event.mode)));
  }
}
