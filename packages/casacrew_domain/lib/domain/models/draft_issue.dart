part of 'draft.dart';

/// Cosa impedisce di scaricare o salvare una bozza. Lo restituiscono
/// [PropertySubject.validate], [TopicSubject.validate] e [Draft.issues].
enum DraftIssue {
  // ── Comuni ───────────────────────────────────────────────────────────────
  missingTitle,
  titleTooLong,

  // ── Immobile ─────────────────────────────────────────────────────────────
  missingCity,
  invalidSqm,
  invalidRooms,
  invalidBaths,
  invalidPrice,

  /// "Appena messo in vendita" vale solo per un contratto di vendita.
  newListingRequiresSale,

  /// "Venduto in XX giorni": giorni da 1 a 9999.
  soldRequiresDays,

  /// "Venduto" vale solo per un contratto di vendita.
  soldRequiresSale,
  openHouseMissingDate,

  /// L'orario di fine deve essere dopo quello di inizio.
  openHouseInvalidTimeRange,

  // ── Argomento ────────────────────────────────────────────────────────────
  bodyTooLong,
}

/// Limiti dei testi sulla grafica, uguali ai vincoli su Supabase.
abstract final class DraftLimits {
  static const int topicTitle = 90;
  static const int topicBody = 240;

  /// Firma dei post su un argomento: caratteri e righe (vecchia app).
  static const int signatureText = 220;
  static const int signatureTextRows = 4;
  static const int soldInDaysMax = 9999;
}
