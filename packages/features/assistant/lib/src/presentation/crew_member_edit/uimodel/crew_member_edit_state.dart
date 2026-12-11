import 'package:casacrew_domain/casacrew_domain.dart';

/// Lo stato di Modifica membro: il membro salvato e i valori che l'utente sta
/// cambiando (salvati solo con "Salva").
class CrewMemberEditData {
  const CrewMemberEditData({
    this.member,
    this.name = '',
    this.character = Character.empathetic,
    this.nameError = false,
    this.isSaving = false,
  });

  /// Il membro com'è salvato; `null` finché non arriva.
  final CrewMember? member;

  final String name;
  final Character character;
  final bool nameError;
  final bool isSaving;

  CrewMemberEditData copyWith({
    CrewMember? member,
    String? name,
    Character? character,
    bool? nameError,
    bool? isSaving,
  }) => CrewMemberEditData(
    member: member ?? this.member,
    name: name ?? this.name,
    character: character ?? this.character,
    nameError: nameError ?? this.nameError,
    isSaving: isSaving ?? this.isSaving,
  );
}
