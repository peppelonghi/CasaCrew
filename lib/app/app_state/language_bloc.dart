import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Stato della lingua attiva.
@immutable
class LanguageState {
  const LanguageState({required this.currentLanguage});

  final Locale currentLanguage;

  @override
  bool operator ==(Object other) =>
      other is LanguageState && other.currentLanguage == currentLanguage;

  @override
  int get hashCode => currentLanguage.hashCode;
}

sealed class LanguageEvent {
  const LanguageEvent();
}

/// Seleziona una nuova lingua.
final class LanguageSelected extends LanguageEvent {
  const LanguageSelected(this.locale);

  final Locale locale;
}

/// Espone la lingua attiva.
///
/// In memoria nel template: per persistere la scelta aggiungi un
/// `PreferencesRepository` e ascolta il suo stream con `emit.forEach`.
class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageBloc({Locale initial = const Locale('it')})
    : super(LanguageState(currentLanguage: initial)) {
    on<LanguageSelected>(
      (event, emit) => emit(LanguageState(currentLanguage: event.locale)),
    );
  }
}
