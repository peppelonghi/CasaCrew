import 'dart:convert';

/// Un campo di una riga come lo vede il confronto a tre: [name] è la chiave
/// nel JSON di `syncBase`/`syncTheirs`, `value` il valore (una lista per i
/// campi che vanno insieme, es. inizio e fine), `copyFrom` lo copia da
/// un'altra riga.
///
/// [missingBaseValue] è il valore da usare quando la base è stata salvata da
/// una versione dell'app che questo campo non lo aveva ancora.
final class SyncField<E> {
  const SyncField(
    this.name,
    this._value,
    this._copyFrom, {
    this.missingBaseValue,
    this.hasMissingBaseValue = false,
  });

  final String name;
  final Object? Function(E row) _value;
  final E Function(E into, E from) _copyFrom;
  final Object? missingBaseValue;

  /// `true` se [missingBaseValue] va usato (anche quando vale `null`).
  final bool hasMissingBaseValue;

  /// Il valore del campo in forma JSON (null, String, num, bool o liste di
  /// questi).
  Object? json(E row) => _jsonOf(_value(row));

  /// [into] con questo campo copiato da [from].
  E copyInto(E into, {required E from}) => _copyFrom(into, from);
}

/// I campi di [row] in JSON: il formato di `syncBase` e `syncTheirs`.
String syncFieldsToJson<E>(List<SyncField<E>> fields, E row) =>
    jsonEncode({for (final field in fields) field.name: field.json(row)});

Object? _jsonOf(Object? value) => switch (value) {
      null || String() || num() || bool() => value,
      DateTime() => value.toUtc().toIso8601String(),
      Enum() => value.name,
      List() => value.map(_jsonOf).toList(),
      _ => throw ArgumentError('Tipo non supportato nel sync: ${value.runtimeType}'),
    };
