import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';

import '../datasource/crew/crew_local_datasource.dart';

/// La squadra dell'utente, implementazione di [CrewRepository].
///
/// Per ora vive in memoria in un `BehaviorSubject`: parte da [defaultCrew]
/// (Mia, Leo, Nico) e le modifiche durano finché l'app resta aperta. Ogni
/// [save] emette la nuova lista, così il tab Team si aggiorna da solo.
/// Dopo: jsonb `assistants` su Supabase, una riga per utente.
@LazySingleton(as: CrewRepository)
class CrewRepositoryImpl implements CrewRepository {
  CrewRepositoryImpl({required CrewLocalDataSource localDataSource})
    : _localDataSource = localDataSource;

  // ignore: unused_field
  final CrewLocalDataSource _localDataSource;

  static const defaultCrew = [
    CrewMember(role: CrewRole.marketing, name: 'Mia', character: Character.brilliant),
    CrewMember(role: CrewRole.clients, name: 'Leo', character: Character.empathetic),
    CrewMember(role: CrewRole.visits, name: 'Nico', character: Character.precise),
  ];

  final _crew = BehaviorSubject<List<CrewMember>>.seeded(defaultCrew);

  @override
  Stream<Result<List<CrewMember>>> watchAll() =>
      _crew.stream.map(Result<List<CrewMember>>.success);

  /// Sostituisce il membro con lo stesso ruolo (o lo aggiunge), con il nome
  /// ripulito dagli spazi. Rifiuta un nome vuoto o più lungo di
  /// [CrewMember.nameMaxLength].
  @override
  Future<Result<void>> save(CrewMember member) async {
    final name = member.name.trim();
    if (name.isEmpty || name.length > CrewMember.nameMaxLength) {
      return Result.failure(const GenericError('Nome non valido', 'crew_invalid_name'));
    }
    final current = _crew.value;
    final next = [
      for (final m in current) m.role == member.role ? member.copyWith(name: name) : m,
      if (!current.any((m) => m.role == member.role)) member.copyWith(name: name),
    ]..sort((a, b) => a.role.index.compareTo(b.role.index));
    _crew.add(next);
    return Result.success(null);
  }
}
