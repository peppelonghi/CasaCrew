import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/foundation.dart';
import 'package:mocktail/mocktail.dart';

/// Base di ogni test (repository, use case, mapper, ViewModel).
///
/// La sottoclasse dichiara i test in [tests] e prepara mock e stub in
/// [setUpEach]; il `main` del file è `void main() => MioTest().run();`.
///
/// - Prima di ogni test: [setUpEach].
/// - Dopo ogni test: [tearDownEach], che azzera lo stato di mocktail.
/// - [pump] fa girare la coda degli eventi (microtask e timer a zero), così
///   gli handler dei ViewModel arrivano in fondo.
///
/// Mai `resetMocktailState()` a mano nelle sottoclassi: lo fa la base.
abstract class BaseTest {
  /// Registra setUp, tearDown e i test del file.
  void run() {
    setUp(setUpEach);
    tearDown(tearDownEach);
    tests();
  }

  /// Dichiara i test con `test(...)` / `group(...)`.
  @protected
  void tests();

  /// Crea i mock e definisce gli stub comuni a tutti i test del file.
  @protected
  void setUpEach() {}

  @protected
  @mustCallSuper
  Future<void> tearDownEach() async {
    resetMocktailState();
  }

  /// Fa girare la coda degli eventi finché il lavoro asincrono accodato è finito.
  @protected
  Future<void> pump([int rounds = 20]) async {
    for (var i = 0; i < rounds; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }
}
