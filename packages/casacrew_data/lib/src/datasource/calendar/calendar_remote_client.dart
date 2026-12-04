import 'package:injectable/injectable.dart';


/// Remote datasource interface for CalendarEvent (API/network).
///
/// Defines contracts for remote API operations.
abstract class CalendarRemoteClient {
  // TODO: Define your remote datasource methods here.
  // Use domain model for network communication.
  // Example:
  // Future<CalendarEvent> getById(String id);
  // Future<List<CalendarEvent>> getAll();
  // Future<CalendarEvent> create(CalendarEvent item);
}

/// Implementazione di [CalendarRemoteClient], registrata nel DI.
/// Per le API inietta il client Retrofit da `casacrew_network`.
@LazySingleton(as: CalendarRemoteClient)
class CalendarRemoteClientImpl implements CalendarRemoteClient {
  // TODO: implementa i metodi dell'interfaccia.
}
