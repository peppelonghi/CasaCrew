import 'package:flutter/painting.dart';

/// Portrait positioning: scale in % (50–200), offsets from -100 to 100.
class PortraitLayout {
  const PortraitLayout({this.scale = 100, this.x = 0, this.y = 0});
  final double scale;
  final double x;
  final double y;
}

/// Agent signature and branding.
class AgentBrand {
  const AgentBrand({
    this.name = '',
    this.role = '',
    this.contact = '',
    this.signatureText = '',
    this.logo,
    this.portrait,
    this.logoOnDark = false,
    this.portraitLayout = const PortraitLayout(),
  });

  final String name;
  final String role;
  final String contact;

  /// Firma dei post su un argomento: testo libero su più righe. Le grafiche
  /// di un immobile usano [name], [role] e [contact].
  final String signatureText;
  final ImageProvider? logo;

  /// Cutout PNG: transparency is preserved.
  final ImageProvider? portrait;
  final bool logoOnDark;
  final PortraitLayout portraitLayout;
}
