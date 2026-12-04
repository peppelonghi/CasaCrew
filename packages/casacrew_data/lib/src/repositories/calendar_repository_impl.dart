import 'package:injectable/injectable.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

import '../datasource/calendar/calendar_remote_client.dart';

/// Implementation of CalendarRepository.
///
/// Coordinates data sources:

/// - CalendarRemoteClient (remote API)

///
/// Exposes domain models via Result<T> for functional error handling.
/// Registrato nel DI da injectable: rilancia build_runner dopo le modifiche.
@LazySingleton(as: CalendarRepository)
class CalendarRepositoryImpl implements CalendarRepository {
  final CalendarRemoteClient _remoteClient;

  CalendarRepositoryImpl({required CalendarRemoteClient remoteClient})
    : _remoteClient = remoteClient;

  // TODO: Implement your repository methods here.
  // Use Result<T>.success() / Result<T>.failure() for functional error handling.
  // Use mapper extensions to convert DTO/Entity → domain models.

  // Example pattern (Future):
  //
  // Future<Result<CalendarEvent>> getById(String id) async {
  //   try {
  //     final dto = await _remoteClient.getById(id);
  //     return Result.success(dto.toDomain());
  //   } catch (e) {
  //     return Result.failure(GenericError(e.toString()));
  //   }
  // }
}
