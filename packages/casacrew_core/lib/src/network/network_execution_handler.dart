import 'dart:async';
import 'package:async/async.dart' hide Result;
import '../fp/result.dart';
import '../base/failure.dart';
import 'package:injectable/injectable.dart';
import 'connectivity_service.dart';
import '../utils/casacrew_print.dart';

/// Errore restituito quando un'operazione di rete viene annullata.
class NetworkCancelledError extends CasacrewError<dynamic> {
  const NetworkCancelledError() : super('Network operation cancelled');
}

/// Interfaccia per eseguire e gestire chiamate di rete con supporto integrato
/// per: verifica connettività, esecuzione singola, esecuzione parallela,
/// esecuzione sequenziale e annullamento delle operazioni in corso.
abstract class NetworkExecutionHandler {
  /// Verifica se esiste un'operazione attiva per la [key] specificata.
  bool isKeyActive(String key);

  /// Esegue una singola chiamata di rete [action] identificata da una [key] univoca.
  /// Se un'operazione con la stessa [key] è già in corso, viene annullata automaticamente.
  Future<Result<T>> call<T>({
    required String key,
    required Future<Result<T>> Function() action,
  });

  /// Esegue più chiamate di rete in parallelo.
  /// Restituisce una mappa chiave → [Result].
  /// Se una singola chiamata viene annullata, la sua chiave conterrà un [NetworkCancelledError].
  Future<Map<String, Result<dynamic>>> callsNetwork(
    Map<String, Future<Result<dynamic>> Function()> calls,
  );

  /// Esegue più chiamate di rete in sequenza (una dopo l'altra).
  /// Se una chiamata fallisce o viene annullata, l'esecuzione si interrompe
  /// immediatamente e le chiamate rimanenti ricevono un [NetworkCancelledError].
  Future<Map<String, Result<dynamic>>> callsNetworkSequence(
    Map<String, Future<Result<dynamic>> Function()> calls,
  );

  /// Annulla l'operazione attiva identificata dalla [key].
  void close(String key);

  /// Annulla tutte le operazioni attive e svuota il registro interno.
  void closeAll();
}

/// Implementazione concreta di [NetworkExecutionHandler].
@LazySingleton(as: NetworkExecutionHandler)
class NetworkExecutionHandlerImpl implements NetworkExecutionHandler {
  final ConnectivityService _connectivityService;
  final Map<String, CancelableOperation<dynamic>> _activeOperations = {};

  NetworkExecutionHandlerImpl(this._connectivityService);

  @override
  bool isKeyActive(String key) => _activeOperations.containsKey(key);

  @override
  Future<Result<T>> call<T>({
    required String key,
    required Future<Result<T>> Function() action,
  }) async {
    casacrewPrint('NetworkExecutionHandler: call started for key: $key');
    try {
      casacrewPrint(
        'NetworkExecutionHandler: checking connection for key: $key...',
      );
      final hasConnection = await _connectivityService.hasConnection().timeout(
        const Duration(seconds: 4),
        onTimeout: () {
          casacrewPrint(
            'NetworkExecutionHandler: check connection timed out for key: $key!',
          );
          return false;
        },
      );
      casacrewPrint(
        'NetworkExecutionHandler: hasConnection = $hasConnection for key: $key',
      );
      if (!hasConnection) {
        return Result.failure(const NoInternetConnectionError());
      }

      // Annulla l'eventuale operazione precedente con la stessa chiave
      close(key);

      casacrewPrint('NetworkExecutionHandler: invoking action for key: $key');
      final operation = CancelableOperation.fromFuture(action());
      _activeOperations[key] = operation;

      casacrewPrint(
        'NetworkExecutionHandler: awaiting operation value or cancellation for key: $key',
      );
      final result = await operation.valueOrCancellation();
      casacrewPrint(
        'NetworkExecutionHandler: operation finished for key: $key, isCanceled = ${operation.isCanceled}, result = $result',
      );
      if (result == null || operation.isCanceled) {
        return Result.failure(const NetworkCancelledError());
      }
      return result;
    } catch (e, stack) {
      casacrewPrint(
        'NetworkExecutionHandler: error for key: $key: $e\n$stack',
      );
      if (e is TimeoutException) {
        return Result.failure(
          const GenericError('TimeoutException: operation timed out'),
        );
      }
      return Result.failure(GenericError(e.toString()));
    } finally {
      _activeOperations.remove(key);
      casacrewPrint('NetworkExecutionHandler: call finished for key: $key');
    }
  }

  @override
  Future<Map<String, Result<dynamic>>> callsNetwork(
    Map<String, Future<Result<dynamic>> Function()> calls,
  ) async {
    final hasConnection = await _connectivityService.hasConnection();
    if (!hasConnection) {
      return {
        for (final key in calls.keys)
          key: Result.failure(const NoInternetConnectionError()),
      };
    }

    final Map<String, Result<dynamic>> results = {};
    final List<Future<void>> futures = [];

    for (final entry in calls.entries) {
      final key = entry.key;
      final action = entry.value;

      close(key);

      final operation = CancelableOperation.fromFuture(action());
      _activeOperations[key] = operation;

      futures.add(
        operation
            .valueOrCancellation()
            .then<void>(
              (result) {
                if (result == null || operation.isCanceled) {
                  results[key] = Result.failure(const NetworkCancelledError());
                } else {
                  results[key] = result;
                }
              },
              onError: (Object err) {
                if (operation.isCanceled) {
                  results[key] = Result.failure(const NetworkCancelledError());
                } else if (err is CasacrewError) {
                  results[key] = Result.failure(err);
                } else {
                  results[key] = Result.failure(GenericError(err.toString()));
                }
              },
            )
            .whenComplete(() {
              if (_activeOperations[key] == operation) {
                _activeOperations.remove(key);
              }
            }),
      );
    }

    await Future.wait(futures);
    return results;
  }

  @override
  Future<Map<String, Result<dynamic>>> callsNetworkSequence(
    Map<String, Future<Result<dynamic>> Function()> calls,
  ) async {
    final hasConnection = await _connectivityService.hasConnection();
    if (!hasConnection) {
      return {
        for (final key in calls.keys)
          key: Result.failure(const NoInternetConnectionError()),
      };
    }

    final Map<String, Result<dynamic>> results = {};
    bool wasAborted = false;

    for (final entry in calls.entries) {
      final key = entry.key;
      final action = entry.value;

      if (wasAborted) {
        results[key] = Result.failure(const NetworkCancelledError());
        continue;
      }

      close(key);

      final operation = CancelableOperation.fromFuture(action());
      _activeOperations[key] = operation;

      try {
        final result = await operation.valueOrCancellation();
        if (result == null || operation.isCanceled) {
          results[key] = Result.failure(const NetworkCancelledError());
          wasAborted = true;
        } else {
          results[key] = result;
          if (result.isFailure) wasAborted = true;
        }
      } catch (err) {
        wasAborted = true;
        if (operation.isCanceled) {
          results[key] = Result.failure(const NetworkCancelledError());
        } else if (err is CasacrewError) {
          results[key] = Result.failure(err);
        } else {
          results[key] = Result.failure(GenericError(err.toString()));
        }
      } finally {
        if (_activeOperations[key] == operation) {
          _activeOperations.remove(key);
        }
      }
    }

    return results;
  }

  @override
  void close(String key) {
    _activeOperations[key]?.cancel();
    _activeOperations.remove(key);
  }

  @override
  void closeAll() {
    for (final op in _activeOperations.values) {
      op.cancel();
    }
    _activeOperations.clear();
  }
}
