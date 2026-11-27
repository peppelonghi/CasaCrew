import 'app_environment.dart';

/// Holds the base URL shared by the Retrofit clients. Di default è quello
/// dell'ambiente attivo ([AppEnvironment]).
class NetworkConfig {
  final String baseUrl;

  const NetworkConfig({this.baseUrl = AppEnvironment.apiBaseUrl});
}
