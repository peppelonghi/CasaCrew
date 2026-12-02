import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:flutter/painting.dart';

/// Lunghezze massime dei campi della firma.
abstract final class SignatureLimits {
  static const int name = 55;
  static const int role = 55;
  static const int contact = 80;
}

/// Firma di esempio, come `DEMO_BRAND` della vecchia app: ritratto demo e
/// logo Platinum scuro su sfondo chiaro.
const DraftSignature demoSignature = DraftSignature(
  name: 'Marco Rossi',
  role: 'Agente immobiliare',
  contact: '',
  portraitUrl: demoConsultantPortrait,
  portraitScale: 100,
  portraitX: 0,
  portraitY: 0,
  logoUrl: demoPlatinumLogoDark,
  logoOnDark: false,
);

/// Una modifica alla firma: solo i campi non null cambiano.
class SignatureEdit {
  const SignatureEdit({
    this.name,
    this.role,
    this.contact,
    this.text,
    this.portraitUrl,
    this.portraitScale,
    this.portraitX,
    this.portraitY,
    this.logoUrl,
    this.logoOnDark,
  });

  final String? name;
  final String? role;
  final String? contact;

  /// Firma libera dei post (Contenuti social).
  final String? text;
  final String? portraitUrl;
  final double? portraitScale;
  final double? portraitX;
  final double? portraitY;
  final String? logoUrl;
  final bool? logoOnDark;
}

String? _clamp(String? value, int max) =>
    value == null || value.length <= max ? value : value.substring(0, max);

/// Le modifiche alla firma comuni ai due tab.
extension DraftSignatureEdits on DraftSignature {
  DraftSignature _with({
    bool clearPortrait = false,
    bool clearLogo = false,
    SignatureEdit edit = const SignatureEdit(),
  }) => DraftSignature(
    name: _clamp(edit.name, SignatureLimits.name) ?? name,
    role: _clamp(edit.role, SignatureLimits.role) ?? role,
    contact: _clamp(edit.contact, SignatureLimits.contact) ?? contact,
    text: _clamp(edit.text, DraftLimits.signatureText) ?? text,
    portraitUrl: clearPortrait ? null : (edit.portraitUrl ?? portraitUrl),
    portraitScale: edit.portraitScale ?? portraitScale,
    portraitX: edit.portraitX ?? portraitX,
    portraitY: edit.portraitY ?? portraitY,
    logoUrl: clearLogo ? null : (edit.logoUrl ?? logoUrl),
    logoOnDark: edit.logoOnDark ?? logoOnDark,
  );

  DraftSignature applying(SignatureEdit edit) => _with(edit: edit);

  DraftSignature withoutPortrait() => _with(clearPortrait: true);

  DraftSignature withoutLogo() => _with(clearLogo: true);

  /// Ritratto a dimensione e posizione di partenza.
  DraftSignature withPortraitReset() => _with(
    edit: const SignatureEdit(portraitScale: 100, portraitX: 0, portraitY: 0),
  );

  /// "Prova l'altra versione del logo Platinum": scambia logo scuro e chiaro
  /// insieme allo sfondo (vecchia app: `logo: logoOnDark ? dark : cream`).
  DraftSignature withOtherPlatinumLogo() {
    final onDark = logoOnDark ?? false;
    return _with(
      edit: SignatureEdit(
        logoUrl: onDark ? demoPlatinumLogoDark : demoPlatinumLogoLight,
        logoOnDark: !onDark,
      ),
    );
  }

  /// "Usa logo RE/MAX Platinum" di Contenuti social: logo chiaro su sfondo
  /// scuro, come il default della vecchia app (`editorialDefault`).
  DraftSignature withPlatinumLogo() => _with(
    edit: const SignatureEdit(logoUrl: demoPlatinumLogoLight, logoOnDark: true),
  );

  /// La firma come la disegna la grafica.
  AgentBrand toAgentBrand() => AgentBrand(
    name: name ?? '',
    role: role ?? '',
    contact: contact ?? '',
    signatureText: text ?? '',
    logo: logoUrl != null ? graphicImage(logoUrl!) : null,
    portrait: portraitUrl != null ? graphicImage(portraitUrl!) : null,
    logoOnDark: logoOnDark ?? false,
    portraitLayout: PortraitLayout(
      scale: portraitScale ?? 100,
      x: portraitX ?? 0,
      y: portraitY ?? 0,
    ),
  );

  /// Nome e contatto per la didascalia del post.
  String captionLine() => [
    if ((name ?? '').trim().isNotEmpty) name!.trim(),
    if ((contact ?? '').trim().isNotEmpty) contact!.trim(),
  ].join(' · ');
}

/// Mongolfiera: come la vecchia app, sempre in Platinum classico.
ImageProvider? graphicBadgeFor(GraphicTemplate template) =>
    template.layout == GraphicTemplateLayout.classico
        ? graphicImage(platinumBalloon)
        : null;
