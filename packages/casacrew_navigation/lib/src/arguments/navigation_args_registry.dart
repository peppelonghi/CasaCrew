import 'package:flutter/foundation.dart';
import '../router/navigation_types.dart';

/// Definizione del tipo di funzione (Transformer) che prende un argomento sorgente
/// di tipo [Source] e lo converte in un argomento destinazione di tipo [Target].
typedef NavigationArgsTransformer<
  Source extends NavigationArgs,
  Target extends NavigationArgs
> = Target Function(Source source);

/// Registro centrale per la trasformazione dinamica degli argomenti di navigazione
/// tra moduli di feature disaccoppiati a tempo di esecuzione (runtime).
///
/// Questo registro permette alle micro-feature di rimanere isolate al 100% l'una dall'altra:
/// una feature A emette il proprio [NavigationArgs] in uscita, e una feature B riceve il proprio
/// [NavigationArgs] in ingresso. La Root App (orchestratore) registra l'adattatore tipizzato qui dentro
/// all'avvio dell'applicazione.
class NavigationArgsRegistry {
  // Dizionario bidimensionale statico: associa il tipo sorgente (Source)
  // a una mappa di funzioni convertitrici indicizzate per tipo destinazione (Target).
  static final Map<Type, Map<Type, Function>> _registry = {};

  /// Registra una funzione convertitrice (transformer) che mappa gli argomenti
  /// dal tipo [Source] al tipo [Target].
  ///
  /// Questa chiamata viene eseguita solitamente all'avvio dell'app nell'orchestratore di routing.
  static void register<
    Source extends NavigationArgs,
    Target extends NavigationArgs
  >(NavigationArgsTransformer<Source, Target> transformer) {
    // Inizializza la sotto-mappa per il tipo sorgente se non esiste ancora
    _registry[Source] ??= {};
    // Registra la funzione convertitrice per il tipo destinazione specificato
    _registry[Source]![Target] = transformer;
  }

  /// Trasforma l'oggetto sorgente [source] nel tipo destinazione richiesto [Target].
  ///
  /// 1. Se il [source] è nullo, restituisce il valore di ripiego tramite [fallback].
  /// 2. Se il [source] è già del tipo corretto [Target], lo restituisce direttamente (nessuna conversione).
  /// 3. Cerca nel registro a runtime se esiste un adattatore registrato per il tipo di [source]
  ///    che vada a generare il tipo [Target]. Se lo trova, lo esegue e restituisce il risultato.
  /// 4. Se ci sono parametri URL [queryParameters], applica la copia polimorfica [copyWithQuery].
  /// 5. In tutti gli altri casi, restituisce il valore di ripiego configurato in [fallback].
  static Target transform<Target extends NavigationArgs>(
    Object? source, {
    Map<String, String>? queryParameters,
    required Target Function() fallback,
  }) {
    Target result;

    if (source == null) {
      result = fallback();
    } else if (source is Target) {
      result = source;
    } else if (source is NavigationArgs) {
      final sourceMap = _registry[source.runtimeType];
      if (sourceMap != null) {
        final transformer = sourceMap[Target];
        if (transformer != null) {
          result = transformer(source) as Target;
        } else {
          result = _handleMissingTransformer<Target>(source, fallback);
        }
      } else {
        result = _handleMissingTransformer<Target>(source, fallback);
      }
    } else {
      result = fallback();
    }

    // Se sono presenti queryParameters di un deep-link, applica la sovrascrittura polimorfica
    if (queryParameters != null && queryParameters.isNotEmpty) {
      result = result.copyWithQuery(queryParameters) as Target;
    }

    return result;
  }

  /// Tries to transform [source] to [Target]. Returns null if no transformer
  /// is registered and [source] is not already a [Target]. Never falls back.
  static Target? tryTransform<Target extends NavigationArgs>(
    Object? source, {
    Map<String, String>? queryParameters,
  }) {
    Target? result;
    if (source is Target) {
      result = source;
    } else if (source is NavigationArgs) {
      final transformer = _registry[source.runtimeType]?[Target];
      if (transformer != null) result = transformer(source) as Target;
    }
    if (result == null) return null;
    if (queryParameters != null && queryParameters.isNotEmpty) {
      return result.copyWithQuery(queryParameters) as Target;
    }
    return result;
  }

  static Target _handleMissingTransformer<Target extends NavigationArgs>(
    Object source,
    Target Function() fallback,
  ) {
    if (kDebugMode) {
      debugPrint(
        '⚠️ SMART DRIP NAVIGATION WARNING: Ricevuto un argomento di tipo ${source.runtimeType} '
        'per la destinazione $Target, ma non è stato registrato alcun convertitore '
        'in AppRouter! Assicurati di aggiungere la registrazione:\n'
        '  NavigationArgsRegistry.register<${source.runtimeType}, $Target>((source) => ...);\n'
        'Verrà utilizzato il valore di ripiego (fallback).',
      );
    }
    return fallback();
  }
}
