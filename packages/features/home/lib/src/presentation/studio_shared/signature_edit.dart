import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:flutter/painting.dart';

/// Lunghezze massime dei campi della firma.
abstract final class SignatureLimits {
  static const int name = 55;
  static const int role = 55;
  static const int contact = 80;
}

/// Ritorna `true` se la firma ha almeno un dato o media configurato.
bool hasConfiguredSignature(DraftSignature? signature) {
  if (signature == null) return false;
  return (signature.name?.trim().isNotEmpty ?? false) ||
      (signature.role?.trim().isNotEmpty ?? false) ||
      (signature.contact?.trim().isNotEmpty ?? false) ||
      (signature.text?.trim().isNotEmpty ?? false) ||
      signature.portraitUrl != null ||
      signature.logoUrl != null ||
      signature.logoDarkUrl != null;
}

/// Seleziona il logo del Profilo coerente con [onDark] (usando l'altro come fallback).
String? resolveProfileLogoForMode(
  DraftSignature? profileSignature, {
  required bool onDark,
}) {
  if (profileSignature == null) return null;
  return onDark
      ? (profileSignature.logoDarkUrl ?? profileSignature.logoUrl)
      : (profileSignature.logoUrl ?? profileSignature.logoDarkUrl);
}

/// Aggiorna la firma locale quando cambia il Profilo salvato:
/// - se la firma corrente è vuota o coincide con il profilo precedente,
///   adotta integralmente la nuova firma del profilo;
/// - altrimenti aggiorna solo i campi e i media rimasti uguali al profilo
///   precedente, preservando eventuali personalizzazioni o rimozioni locali.
DraftSignature syncSignatureWithProfile({
  required DraftSignature current,
  required DraftSignature? previousProfile,
  required DraftSignature nextProfile,
}) {
  final nextResolved = nextProfile.copyWith(
    logoUrl: resolveProfileLogoForMode(
      nextProfile,
      onDark: nextProfile.logoOnDark ?? false,
    ),
  );
  if (current == const DraftSignature()) return nextResolved;
  if (previousProfile == null) return current;
  final prevResolved = previousProfile.copyWith(
    logoUrl: resolveProfileLogoForMode(
      previousProfile,
      onDark: previousProfile.logoOnDark ?? false,
    ),
  );
  if (current == previousProfile || current == prevResolved) {
    return nextResolved;
  }
  final currentOnDark = current.logoOnDark ?? false;
  final prevLogo = resolveProfileLogoForMode(
    previousProfile,
    onDark: currentOnDark,
  );
  final nextLogo = resolveProfileLogoForMode(
    nextProfile,
    onDark: currentOnDark,
  );
  return current.copyWith(
    name: current.name == previousProfile.name ? nextProfile.name : current.name,
    role: current.role == previousProfile.role ? nextProfile.role : current.role,
    contact: current.contact == previousProfile.contact
        ? nextProfile.contact
        : current.contact,
    text: current.text == previousProfile.text ? nextProfile.text : current.text,
    portraitUrl: current.portraitUrl == previousProfile.portraitUrl
        ? nextProfile.portraitUrl
        : current.portraitUrl,
    logoUrl: current.logoUrl == prevLogo ? nextLogo : current.logoUrl,
    logoDarkUrl: nextProfile.logoDarkUrl,
  );
}

const String profileMediaRef = '__profile__';

bool _isPortableMediaRef(String? ref) =>
    ref != null &&
    (ref.startsWith('http://') ||
        ref.startsWith('https://') ||
        ref.startsWith('asset:'));

/// Rimuove eventuali path locali/cache di ritratto e logo prima di salvare
/// una bozza: se presenti, salva [profileMediaRef] così al "Riprendi" li
/// riaggancia dal Profilo; se `null` (rimossi dall'utente), restano `null`.
DraftSignature stripLocalSignatureMedia(DraftSignature signature) {
  String? encode(String? ref) {
    if (ref == null) return null;
    return _isPortableMediaRef(ref) ? ref : profileMediaRef;
  }

  return DraftSignature(
    name: signature.name,
    role: signature.role,
    contact: signature.contact,
    text: signature.text,
    portraitUrl: encode(signature.portraitUrl),
    portraitScale: signature.portraitScale,
    portraitX: signature.portraitX,
    portraitY: signature.portraitY,
    logoUrl: encode(signature.logoUrl),
    logoOnDark: signature.logoOnDark,
  );
}

/// Risolve gli eventuali marker [profileMediaRef] usando la firma del Profilo,
/// lasciando `null` i media che l'utente aveva rimosso sulla bozza.
DraftSignature resolveSignatureMediaFromProfile(
  DraftSignature draftSignature,
  DraftSignature? profileSignature,
) {
  String? decode(String? ref, String? profileRef) {
    if (ref == profileMediaRef) return profileRef;
    return ref;
  }

  return DraftSignature(
    name: draftSignature.name,
    role: draftSignature.role,
    contact: draftSignature.contact,
    text: draftSignature.text,
    portraitUrl: decode(
      draftSignature.portraitUrl,
      profileSignature?.portraitUrl,
    ),
    portraitScale: draftSignature.portraitScale,
    portraitX: draftSignature.portraitX,
    portraitY: draftSignature.portraitY,
    logoUrl: decode(draftSignature.logoUrl, profileSignature?.logoUrl),
    logoOnDark: draftSignature.logoOnDark,
  );
}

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
