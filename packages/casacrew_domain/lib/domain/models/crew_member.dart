import 'package:equatable/equatable.dart';

/// Il ruolo di un membro della squadra. Decide quali attività offre
/// (vedi [CrewTaskKind.of]) ed è la chiave del membro: uno per ruolo.
enum CrewRole { marketing, clients, visits }

/// Il carattere di un membro: il tono di partenza dei testi preparati con lui.
///
/// Nella schermata Attività si può cambiare sul singolo testo: il valore
/// scelto finisce in [CrewTask.tone]. I generator lo traducono in frasi
/// (`CrewVoice` in casacrew_data).
enum Character { precise, empathetic, brilliant }

/// Un membro della squadra (Mia, Leo, Nico…). Pattern **Persona**
/// (Parameter Object).
///
/// È solo un profilo: non esegue niente. Viaggia come parametro di
/// [TaskGenerator.generate] e [CrewTaskRunner.run], dove nome e carattere
/// colorano il testo. Il [role] fa da chiave: [CrewRepository.save] aggiorna
/// il membro con lo stesso ruolo.
///
/// Chi lo usa: tab Team (card), schermata Attività (tono di partenza),
/// Modifica membro (nome e carattere).
class CrewMember extends Equatable {
  const CrewMember({
    required this.role,
    required this.name,
    required this.character,
    this.active = true,
  });

  final CrewRole role;

  /// Massimo [nameMaxLength] caratteri.
  final String name;

  final Character character;

  /// Un membro disattivato non mostra le sue attività.
  final bool active;

  static const int nameMaxLength = 24;

  CrewMember copyWith({String? name, Character? character, bool? active}) =>
      CrewMember(
        role: role,
        name: name ?? this.name,
        character: character ?? this.character,
        active: active ?? this.active,
      );

  @override
  List<Object?> get props => [role, name, character, active];
}
