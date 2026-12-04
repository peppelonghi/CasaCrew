import 'package:injectable/injectable.dart';
/// Local datasource interface for CrewMember (database).
///
/// Defines contracts for local persistence operations.
abstract class CrewLocalDataSource {
  // TODO: Define your local datasource methods here.
  // Example:
  // Future<List<CrewEntity>> getAll();
  // Future<CrewEntity?> getById(String id);
  // Stream<CrewEntity> watchById(String id);
  // Future<void> insert(CrewEntity entity);
  // Future<void> update(CrewEntity entity);
  // Future<void> delete(String id);
  // Future<void> clear();
}

/// Implementazione di [CrewLocalDataSource], registrata nel DI.
/// Per il database inietta `AppDatabase` o un DAO da `casacrew_local`.
@LazySingleton(as: CrewLocalDataSource)
class CrewLocalDataSourceImpl implements CrewLocalDataSource {
  // TODO: implementa i metodi dell'interfaccia.
}
