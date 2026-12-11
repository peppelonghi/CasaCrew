import 'package:equatable/equatable.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import '../domain.dart';


/// Un immobile che Platinotto può usare: la bozza da cui viene.
///
/// Tiene la bozza intera perché serve ad aprire lo Studio su di essa e a
/// salvarne la didascalia; il generator AI manda al server solo [draftId]
/// ([CrewTask.draftId]).
class PlatinottoProperty extends Equatable {
  const PlatinottoProperty({required this.draft, required this.property});

  /// Dalla bozza, se il suo soggetto è un immobile.
  static PlatinottoProperty? fromDraft(Draft draft) => switch (draft.subject) {
        final PropertySubject p => PlatinottoProperty(draft: draft, property: p),
        _ => null,
      };

  final Draft draft;
  final PropertySubject property;

  String get draftId => draft.id;

  @override
  List<Object?> get props => [draft, property];
}
