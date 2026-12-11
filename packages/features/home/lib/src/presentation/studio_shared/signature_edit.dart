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

/// Prepara la firma di una bozza per il salvataggio. Tutto quello che
/// coincide con il Profilo diventa [profileMediaRef], così quando la bozza si
/// riapre segue il Profilo di quel momento:
/// - ritratto e logo: i path locali/cache diventano il marker; gli URL
///   portabili restano; `null` (rimossi dall'utente) resta `null`;
/// - nome, ruolo, contatto e testo: il marker se uguali a quelli di [profile],
///   altrimenti il testo scritto a mano.
DraftSignature stripLocalSignatureMedia(
  DraftSignature signature, {
  DraftSignature? profile,
}) {
  String? encode(String? ref) {
    if (ref == null) return null;
    return _isPortableMediaRef(ref) ? ref : profileMediaRef;
  }

  String? encodeText(String? value, String? profileValue) {
    if (profile == null || value == null || value.trim().isEmpty) return value;
    return value == profileValue ? profileMediaRef : value;
  }

  return DraftSignature(
    name: encodeText(signature.name, profile?.name),
    role: encodeText(signature.role, profile?.role),
    contact: encodeText(signature.contact, profile?.contact),
    text: encodeText(signature.text, profile?.text),
    portraitUrl: encode(signature.portraitUrl),
    portraitScale: signature.portraitScale,
    portraitX: signature.portraitX,
    portraitY: signature.portraitY,
    logoUrl: encode(signature.logoUrl),
    logoOnDark: signature.logoOnDark,
  );
}

/// Risolve i marker [profileMediaRef] della bozza con la firma del Profilo:
/// testi, ritratto e logo prendono i valori attuali del Profilo; i media
/// rimossi dall'utente restano `null`. Senza Profilo i marker diventano
/// `null`: li completa poi [PendingProfileFields].
DraftSignature resolveSignatureMediaFromProfile(
  DraftSignature draftSignature,
  DraftSignature? profileSignature,
) {
  String? decode(String? ref, String? profileRef) {
    if (ref == profileMediaRef) return profileRef;
    return ref;
  }

  return DraftSignature(
    name: decode(draftSignature.name, profileSignature?.name),
    role: decode(draftSignature.role, profileSignature?.role),
    contact: decode(draftSignature.contact, profileSignature?.contact),
    text: decode(draftSignature.text, profileSignature?.text),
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

/// I campi della firma di una bozza che vanno presi dal Profilo ma non si
/// potevano ancora risolvere: la bozza è stata aperta prima che il Profilo
/// fosse caricato. Si applicano con [applyTo] appena il Profilo arriva.
final class PendingProfileFields {
  const PendingProfileFields({
    this.name = false,
    this.role = false,
    this.contact = false,
    this.text = false,
    this.portrait = false,
    this.logo = false,
  });

  /// Dalla firma salvata nella bozza (con i marker): nessuno in sospeso se il
  /// Profilo è già caricato.
  factory PendingProfileFields.of(
    DraftSignature saved,
    DraftSignature? profile,
  ) {
    if (profile != null) return const PendingProfileFields();
    bool marker(String? v) => v == profileMediaRef;
    return PendingProfileFields(
      name: marker(saved.name),
      role: marker(saved.role),
      contact: marker(saved.contact),
      text: marker(saved.text),
      portrait: marker(saved.portraitUrl),
      logo: marker(saved.logoUrl),
    );
  }

  final bool name;
  final bool role;
  final bool contact;
  final bool text;
  final bool portrait;
  final bool logo;

  /// [current] con i campi in sospeso presi da [profile].
  DraftSignature applyTo(DraftSignature current, DraftSignature? profile) =>
      DraftSignature(
        name: name ? profile?.name : current.name,
        role: role ? profile?.role : current.role,
        contact: contact ? profile?.contact : current.contact,
        text: text ? profile?.text : current.text,
        portraitUrl: portrait ? profile?.portraitUrl : current.portraitUrl,
        portraitScale: current.portraitScale,
        portraitX: current.portraitX,
        portraitY: current.portraitY,
        logoUrl: logo
            ? resolveProfileLogoForMode(
                profile,
                onDark: current.logoOnDark ?? false,
              )
            : current.logoUrl,
        logoOnDark: current.logoOnDark,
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
