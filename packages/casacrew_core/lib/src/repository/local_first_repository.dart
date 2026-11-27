import 'dart:async';
import 'package:collection/collection.dart';
import '../utils/casacrew_print.dart';

mixin LocalFirstRepository {
  static const _equality = DeepCollectionEquality();

  Stream<T> streamFetch<T>({
    required T? Function() fromCache,
    required Future<T?> Function() fromLocal,
    required Future<T> Function() fromRemote,
    required void Function(T) toCache,
    required Future<void> Function(T) toLocal,
  }) async* {
    T? emitted;

    final cached = fromCache();
    if (cached != null) {
      yield cached;
      emitted = cached;
    }

    final local = await fromLocal();
    if (local != null && !_equality.equals(emitted, local)) {
      toCache(local);
      yield local;
      emitted = local;
    }

    try {
      final remote = await fromRemote();
      if (!_equality.equals(emitted, remote)) {
        toCache(remote);
        await toLocal(remote);
        yield remote;
      }
    } catch (e, stack) {
      casacrewPrint('LocalFirstRepository remote fetch failed: $e\n$stack');
      if (emitted == null) rethrow;
    }
  }

  Future<T> writeThrough<T>({
    required Future<T> Function() toRemote,
    required FutureOr<void> Function(T result) onSuccess,
  }) async {
    final result = await toRemote();
    await onSuccess(result);
    return result;
  }
}
