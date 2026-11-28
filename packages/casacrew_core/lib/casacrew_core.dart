/// casacrew_core — infrastruttura cross-cutting dell'applicazione.
///
/// Dipende da casacrew_common per i primitivi puri (Result, CasacrewError, ecc.)
/// e aggiunge tutto ciò che richiede Flutter o dipendenze esterne (BLoC, ecc.).
///
/// Regola: nessuna feature e nessun layer infrastrutturale (network, local, data)
/// deve essere importato qui. core non conosce la logica di business.
library;

// Primitivi da common (re-esportati per comodità — nessuno deve importare common direttamente)
export 'src/base/failure.dart';
export 'src/fp/result.dart';
export 'src/utils/validators.dart';
export 'src/utils/cache.dart';
export 'src/extension/string_x.dart';
// Infrastruttura di rete
export 'src/network/connectivity_service.dart';
export 'src/network/network_execution_handler.dart';

// Dependency Injection
export 'src/di/casacrew_core_module.dart';
export 'src/di/injection.module.dart' show CasacrewCorePackageModule;

// Repository base (pattern local-first con cache)
export 'src/repository/local_first_repository.dart';
export 'src/repository/value_stream.dart';

// Contratto degli eventi UI: base per tutti gli eventi emessi dal ViewModel
export 'src/base/ui_event.dart';

// Base classes MVVM: BaseViewModel gestisce stato + eventi.
// NB: BaseScreen/StreamListener sono stati spostati in casacrew_design_system
// (presentazione), così core non dipende più da widget/token UI.
export 'src/viewmodel/base_view_model.dart';
export 'package:flutter_bloc/flutter_bloc.dart' show Emitter;
export 'src/viewmodel/screen_view_model.dart';
export 'src/viewmodel/base_entry_point_view_model.dart';
export 'src/state/entry_point_state.dart';

// Layer di presentazione: modelli per testo, azioni, messaggi, stato UI
export 'src/state/ui_state.dart';
export 'src/uimodel/text/text_ui_model.dart';
export 'src/uimodel/image_ui_model.dart';
export 'src/effect/action_ui_model.dart';
export 'src/effect/message_ui_model.dart';
export 'src/effect/message_event.dart';
export 'src/effect/failure_effect.dart';
export 'src/effect/ui_lifecycle_events.dart';

// UI utilities
// NB: CasacrewSpacing spostato in casacrew_design_system (design token UI).
export 'src/utils/casacrew_print.dart';

// Functional programming utilities
// fpdart è nascosto parzialmente per evitare conflitti con il tipo State di Flutter
export 'package:fpdart/fpdart.dart' hide State;
export 'src/fp/arrow_state.dart';
