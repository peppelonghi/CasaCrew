import 'dart:async';

import 'app_database.dart';

/// Il database del dispositivo **dell'utente collegato**: un file per utente
/// (`casacrew_<userId>`), aperto al login e chiuso al logout.
///
/// Così chi entra dopo un altro sullo stesso dispositivo non vede i suoi dati,
/// e le modifiche non ancora inviate restano nel file del loro autore finché
/// non rientra.
class UserDatabase {
  UserDatabase({AppDatabase Function(String userId)? open}) : _open = open ?? AppDatabase.forUser;

  final AppDatabase Function(String userId) _open;
  final _changes = StreamController<AppDatabase?>.broadcast();
  AppDatabase? _database;
  String? _userId;

  /// L'utente del database aperto; `null` senza nessuno collegato.
  String? get userId => _userId;

  AppDatabase? get currentOrNull => _database;

  /// Il database aperto. Senza utente collegato lancia [NoUserDatabaseException].
  AppDatabase get current => _database ?? (throw const NoUserDatabaseException());

  /// Apre il database di [userId], chiudendo quello di un altro utente.
  Future<void> open(String userId) async {
    if (_userId == userId) return;
    await close();
    _database = _open(userId);
    _userId = userId;
    _changes.add(_database);
  }

  Future<void> close() async {
    final database = _database;
    if (database == null) return;
    _database = null;
    _userId = null;
    _changes.add(null);
    await database.close();
  }

  /// Il database aperto adesso, poi a ogni cambio di utente (`null` = nessuno).
  Stream<AppDatabase?> watch() async* {
    yield _database;
    yield* _changes.stream;
  }
}

/// Si è provato a leggere o scrivere senza un utente collegato.
class NoUserDatabaseException implements Exception {
  const NoUserDatabaseException();

  @override
  String toString() => 'Nessun utente collegato: il database del dispositivo è chiuso.';
}
