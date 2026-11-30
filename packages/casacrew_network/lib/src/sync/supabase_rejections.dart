import 'package:supabase_flutter/supabase_flutter.dart';

/// Codici SQLSTATE di una riga rifiutata dal database: esclusione (`23P01`),
/// unicità (`23505`), check (`23514`), chiave esterna (`23503`) ed eccezione
/// sollevata da un trigger (`P0001`).
const _rejectedCodes = {'23P01', '23505', '23514', '23503', 'P0001'};

final _constraintName = RegExp(r'constraint "([^"]+)"');

/// La regola violata se il database ha rifiutato la riga; `null` per ogni
/// altro errore (accesso, server).
String? rejectionReasonOrNull(PostgrestException error) =>
    _rejectedCodes.contains(error.code) ? rejectionReason(error.message) : null;

/// Il motivo del rifiuto dal messaggio di Postgres: il nome del vincolo se c'è
/// (`... violates check constraint "social_draft_caption_length"`), altrimenti
/// la prima riga del messaggio, che per un trigger è il codice sollevato
/// (`social_draft_limit`).
String rejectionReason(String message) =>
    _constraintName.firstMatch(message)?.group(1) ?? message.split('\n').first.trim();
