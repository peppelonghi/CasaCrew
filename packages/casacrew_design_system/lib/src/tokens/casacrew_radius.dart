import 'package:flutter/material.dart';

/// Design tokens for borders and corners radiuses across the app.
class CasacrewRadius {
  // Raw double values
  static const double kCasacrewRadiusS = 8.0;
  static const double kCasacrewRadiusM = 12.0;
  static const double kCasacrewRadiusL = 16.0;
  static const double kCasacrewRadiusXL = 24.0;
  static const double kCasacrewRadiusXXL = 32.0;

  // Radius objects
  static const Radius rS = Radius.circular(kCasacrewRadiusS);
  static const Radius rM = Radius.circular(kCasacrewRadiusM);
  static const Radius rL = Radius.circular(kCasacrewRadiusL);
  static const Radius rXL = Radius.circular(kCasacrewRadiusXL);
  static const Radius rXXL = Radius.circular(kCasacrewRadiusXXL);

  // BorderRadius objects
  static const BorderRadius brS = BorderRadius.all(rS);
  static const BorderRadius brM = BorderRadius.all(rM);
  static const BorderRadius brL = BorderRadius.all(rL);
  static const BorderRadius brXL = BorderRadius.all(rXL);
  static const BorderRadius brXXL = BorderRadius.all(rXXL);
}
