import 'package:flutter/material.dart';

/// Design tokens for borders and corners radiuses across the app.
class CasacrewRadius {
  // Raw double values
  static const double kCasacrewRadiusS = 8.0;
  static const double kCasacrewRadiusM = 12.0;
  static const double kCasacrewRadiusL = 16.0;
  static const double kCasacrewRadiusXL = 24.0;
  static const double kCasacrewRadiusXXL = 32.0;
  static const double field = 14.0;
  static const double notice = 18.0;
  static const double panel = 22.0;
  static const double composer = 26.0;
  static const double dialog = 28.0;
  static const double pill = 999.0;

  // Radius objects
  static const Radius rS = Radius.circular(kCasacrewRadiusS);
  static const Radius rM = Radius.circular(kCasacrewRadiusM);
  static const Radius rL = Radius.circular(kCasacrewRadiusL);
  static const Radius rXL = Radius.circular(kCasacrewRadiusXL);
  static const Radius rXXL = Radius.circular(kCasacrewRadiusXXL);
  static const Radius rField = Radius.circular(field);
  static const Radius rNotice = Radius.circular(notice);
  static const Radius rPanel = Radius.circular(panel);
  static const Radius rComposer = Radius.circular(composer);
  static const Radius rDialog = Radius.circular(dialog);
  static const Radius rPill = Radius.circular(pill);

  // BorderRadius objects
  static const BorderRadius brS = BorderRadius.all(rS);
  static const BorderRadius brM = BorderRadius.all(rM);
  static const BorderRadius brL = BorderRadius.all(rL);
  static const BorderRadius brXL = BorderRadius.all(rXL);
  static const BorderRadius brXXL = BorderRadius.all(rXXL);
  static const BorderRadius brField = BorderRadius.all(rField);
  static const BorderRadius brNotice = BorderRadius.all(rNotice);
  static const BorderRadius brPanel = BorderRadius.all(rPanel);
  static const BorderRadius brComposer = BorderRadius.all(rComposer);
  static const BorderRadius brDialog = BorderRadius.all(rDialog);
  static const BorderRadius brPill = BorderRadius.all(rPill);
}
