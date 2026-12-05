import 'dart:developer' as dev;

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:injectable/injectable.dart';

import '../datasource/calendar/calendar_remote_client.dart';

@LazySingleton(as: CalendarRepository)
class CalendarRepositoryImpl implements CalendarRepository {
  CalendarRepositoryImpl({
    required CalendarRemoteClient remoteClient,
    required CalendarLocalDataSource localDataSource,
  }) : _remoteClient = remoteClient,
       _local = localDataSource;

  final CalendarRemoteClient _remoteClient;
  final CalendarLocalDataSource _local;

  @override
  Future<Result<CalendarSummary>> getNextEvent() => _run(() async {
    if (!await _local.isConnected()) {
      return const CalendarSummary.disconnected();
    }
    final summary = await _remoteClient.getNextEvent();
    if (summary.status == CalendarConnectionStatus.disconnected) {
      await _local.setConnected(false);
    }
    return summary;
  });

  @override
  Future<Result<CalendarSummary>> connect() => _run(() async {
    final summary = await _remoteClient.connect();
    await _local.setConnected(
      summary.status == CalendarConnectionStatus.connected,
    );
    return summary;
  });

  @override
  Future<Result<void>> disconnect() => _run(() async {
    await _local.setConnected(false);
    await _remoteClient.disconnect();
  });

  Future<Result<T>> _run<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } catch (e, st) {
      dev.log(
        'CalendarRepositoryImpl error: $e',
        name: 'Casacrew.Calendar',
        error: e,
        stackTrace: st,
      );
      return Failure(GenericError(e.toString()));
    }
  }
}
