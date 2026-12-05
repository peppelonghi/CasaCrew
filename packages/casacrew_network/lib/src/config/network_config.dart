import 'app_environment.dart';

/// Holds the base URL and optional API version shared by the Retrofit clients.
/// Di default usa i valori dell'ambiente attivo ([AppEnvironment]).
class NetworkConfig {
  final String baseUrl;
  final String apiVersion;

  const NetworkConfig({
    this.baseUrl = AppEnvironment.apiBaseUrl,
    this.apiVersion = '',
  });

  const NetworkConfig.googleCalendar()
    : baseUrl = AppEnvironment.googleCalendarBaseUrl,
      apiVersion = AppEnvironment.googleCalendarApiVersion;

  /// Base URL con [apiVersion] concatenata (senza slash finale).
  String get versionedBaseUrl {
    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final cleanVersion = apiVersion.replaceAll('/', '').trim();
    if (cleanVersion.isEmpty) return cleanBase;
    return '$cleanBase/$cleanVersion';
  }

  /// Concatena [path] a [versionedBaseUrl].
  String url(String path) {
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    if (cleanPath.isEmpty) return versionedBaseUrl;
    return '$versionedBaseUrl/$cleanPath';
  }
}
