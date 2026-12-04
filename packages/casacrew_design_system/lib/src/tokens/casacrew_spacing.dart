/// Design token: spaziature standard del design system Casacrew.
///
/// Vive in `casacrew_design_system` perché è una concern puramente di UI:
/// nessun layer infrastrutturale (core/data/network) deve dipenderne.
class CasacrewSpacing {
  const CasacrewSpacing._();

  static const double kCasacrewSpacingXS = 4.0;
  static const double kCasacrewSpacingS = 8.0;
  static const double kCasacrewSpacingSM = 12.0;
  static const double kCasacrewSpacingM = 16.0;
  static const double kCasacrewSpacingL = 24.0;
  static const double kCasacrewSpacingXL = 32.0;
  static const double kCasacrewSpacingXXL = 48.0;
}
