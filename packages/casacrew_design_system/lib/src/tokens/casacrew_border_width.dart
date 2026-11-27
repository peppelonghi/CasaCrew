/// Design token: spessori standard per bordi e tratti (stroke) del design
/// system Casacrew. Evita i "magic number" sparsi su `Border`, `BorderSide`
/// e `CircularProgressIndicator.strokeWidth`.
class CasacrewBorderWidth {
  const CasacrewBorderWidth._();

  /// 0.5 — divisori sottilissimi / hairline.
  static const double kCasacrewBorderWidthHairline = 0.5;

  /// 1.0 — bordo sottile standard.
  static const double kCasacrewBorderWidthThin = 1.0;

  /// 1.5 — bordo regolare leggermente marcato.
  static const double kCasacrewBorderWidthRegular = 1.5;

  /// 2.0 — bordo medio.
  static const double kCasacrewBorderWidthMedium = 2.0;

  /// 2.5 — bordo marcato.
  static const double kCasacrewBorderWidthStrong = 2.5;

  /// 3.0 — bordo spesso (es. cornice scanner).
  static const double kCasacrewBorderWidthThick = 3.0;

  /// 4.0 — bordo molto spesso / guide e progress ring.
  static const double kCasacrewBorderWidthHeavy = 4.0;
}
