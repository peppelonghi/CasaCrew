import 'dart:convert';

import 'sync_field.dart';

sealed class MergeResult<E> {
  const MergeResult();
}

/// Nessun vero conflitto: [row] è la versione del server con sopra le mie
/// modifiche.
final class Merged<E> extends MergeResult<E> {
  const Merged(this.row);
  final E row;
}

/// Campi cambiati da entrambi con valori diversi: decide l'utente.
final class Conflicting<E> extends MergeResult<E> {
  const Conflicting(this.fields);
  final List<String> fields;
}

/// Confronto a tre per campo tra [base] (JSON della copia del server da cui
/// sono partito), [mine] e [theirs].
/// Senza base (o illeggibile) non si sa chi ha cambiato cosa: ogni campo
/// diverso è un conflitto.
MergeResult<E> threeWayMerge<E>(
  List<SyncField<E>> fields,
  String? base, {
  required E mine,
  required E theirs,
}) {
  final original = _parse(base);
  var merged = theirs;
  final conflicting = <String>[];
  for (final field in fields) {
    final my = jsonEncode(field.json(mine));
    final their = jsonEncode(field.json(theirs));
    final was = original == null ? null : _baseValue(original, field);
    if (my == their) continue; // uguali: niente da fare
    if (their == was) {
      merged = field.copyInto(merged, from: mine); // cambiato solo da me
    } else if (my == was) {
      continue; // cambiato solo dal collega
    } else {
      conflicting.add(field.name);
    }
  }
  return conflicting.isEmpty ? Merged(merged) : Conflicting(conflicting);
}

Map<String, dynamic>? _parse(String? base) {
  if (base == null) return null;
  try {
    final decoded = jsonDecode(base);
    return decoded is Map<String, dynamic> ? decoded : null;
  } on FormatException {
    return null;
  }
}

/// Il valore del campo nella base, già in JSON; `null` se non si può sapere.
String? _baseValue(Map<String, dynamic> original, SyncField<dynamic> field) {
  if (original.containsKey(field.name)) return jsonEncode(original[field.name]);
  if (field.hasMissingBaseValue) return jsonEncode(field.missingBaseValue);
  return null;
}
