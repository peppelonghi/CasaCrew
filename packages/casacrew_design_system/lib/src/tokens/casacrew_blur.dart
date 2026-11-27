/// Design token: intensità di blur (sigma) per effetti backdrop/glass del
/// design system Casacrew, usati con `ImageFilter.blur`.
class CasacrewBlur {
  const CasacrewBlur._();

  /// 10 — blur leggero.
  static const double kCasacrewBlurS = 10.0;

  /// 12 — blur medio.
  static const double kCasacrewBlurM = 12.0;

  /// 16 — blur marcato (glass card).
  static const double kCasacrewBlurL = 16.0;
}
