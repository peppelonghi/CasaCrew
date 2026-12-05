import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists explicit Google Calendar connection state on this device.
abstract class CalendarLocalDataSource {
  Future<bool> isConnected();
  Future<void> setConnected(bool connected);
}

@LazySingleton(as: CalendarLocalDataSource)
class CalendarLocalDataSourceImpl implements CalendarLocalDataSource {
  CalendarLocalDataSourceImpl([SharedPreferencesAsync? prefs])
    : _prefs = prefs ?? SharedPreferencesAsync();

  static const _connectedKey = 'google_calendar_connected';

  final SharedPreferencesAsync _prefs;

  @override
  Future<bool> isConnected() async =>
      await _prefs.getBool(_connectedKey) ?? false;

  @override
  Future<void> setConnected(bool connected) =>
      _prefs.setBool(_connectedKey, connected);
}
