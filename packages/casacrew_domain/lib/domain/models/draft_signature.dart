part of 'draft.dart';

/// Firma dell'agente sulla grafica.
class DraftSignature extends Equatable {
  const DraftSignature({
    this.name,
    this.role,
    this.contact,
    this.text,
    this.portraitUrl,
    this.portraitScale,
    this.portraitX,
    this.portraitY,
    this.logoUrl,
    this.logoDarkUrl,
    this.logoOnDark,
  });

  final String? name;
  final String? role;
  final String? contact;

  /// Firma dei post su un argomento: testo libero, al massimo
  /// [DraftLimits.signatureTextRows] righe e [DraftLimits.signatureText]
  /// caratteri (vecchia app: `editorial.signature`). Le grafiche di un
  /// immobile usano invece [name], [role] e [contact].
  final String? text;
  final String? portraitUrl;
  final double? portraitScale;
  final double? portraitX;
  final double? portraitY;
  final String? logoUrl;
  final String? logoDarkUrl;

  /// Sfondo scuro dietro un logo chiaro.
  final bool? logoOnDark;

  DraftSignature copyWith({
    String? name,
    String? role,
    String? contact,
    String? text,
    String? portraitUrl,
    double? portraitScale,
    double? portraitX,
    double? portraitY,
    String? logoUrl,
    String? logoDarkUrl,
    bool? logoOnDark,
  }) =>
      DraftSignature(
        name: name ?? this.name,
        role: role ?? this.role,
        contact: contact ?? this.contact,
        text: text ?? this.text,
        portraitUrl: portraitUrl ?? this.portraitUrl,
        portraitScale: portraitScale ?? this.portraitScale,
        portraitX: portraitX ?? this.portraitX,
        portraitY: portraitY ?? this.portraitY,
        logoUrl: logoUrl ?? this.logoUrl,
        logoDarkUrl: logoDarkUrl ?? this.logoDarkUrl,
        logoOnDark: logoOnDark ?? this.logoOnDark,
      );

  @override
  List<Object?> get props => [
        name,
        role,
        contact,
        text,
        portraitUrl,
        portraitScale,
        portraitX,
        portraitY,
        logoUrl,
        logoDarkUrl,
        logoOnDark,
      ];
}
