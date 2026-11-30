/// casacrew_common — primitive condivise, zero dipendenze interne.
///
/// Questo package è l'anello più interno dell'architettura.
/// Può essere importato da qualsiasi layer (domain, core, data, features)
/// senza creare dipendenze circolari.
///
/// Regola: nessun file qui dentro può importare altri package interni del progetto.
/// Solo Dart puro (o package utility senza stato, es. lints).
library;

/// Errori e risultati: concetti di business fondamentali.
/// `Result<T>` modella l'esito di un'operazione (successo o fallimento) in modo type-safe.
/// CasacrewError è la base per tutti gli errori del dominio.
export 'src/failure.dart';
export 'src/result.dart';

/// Contratti condivisi dei canali ViewModel ↔ View.
export 'src/ui_event.dart';

///Utility pure Dart riutilizzabili ovunque.
export 'src/validators.dart';
export 'src/cache.dart';
export 'src/string_x.dart';
export 'src/listing_enums.dart';
