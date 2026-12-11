import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';

/// Service that checks network connectivity status
/// Uses connectivity_plus plugin to detect WiFi, Mobile, or Ethernet connections
@lazySingleton
class ConnectivityService {
  final Connectivity _connectivity;

  ConnectivityService(this._connectivity);

  /// Checks if the device has an active internet connection
  Future<bool> hasConnection() async {
    // Get the current connectivity result (can have multiple connections)
    final List<ConnectivityResult> result = await _connectivity
        .checkConnectivity();

    // Check if ANY of the results indicate connectivity
    // Returns false if the list contains 'none' or is empty
    return !result.contains(ConnectivityResult.none) && result.isNotEmpty;
  }

  /// `true`/`false` a ogni cambio di connessione (solo quando cambia
  /// davvero). Serve a far partire il sync appena torna la rete.
  Stream<bool> watchConnection() => _connectivity.onConnectivityChanged
      .map((results) => results.isNotEmpty && !results.contains(ConnectivityResult.none))
      .distinct();

  /// `true` se il telefono è su Wi-Fi (anche insieme ad altre reti).
  /// Serve per i download pesanti, es. il modello AI sul dispositivo.
  Future<bool> isOnWifi() async =>
      (await _connectivity.checkConnectivity()).contains(ConnectivityResult.wifi);

  /// Gets the current connection type
  Future<ConnectivityResult?> getConnectionType() async {
    // Get the current connectivity result
    final List<ConnectivityResult> results = await _connectivity
        .checkConnectivity();

    // If no connection, return null
    if (results.isEmpty || results.contains(ConnectivityResult.none)) {
      return null;
    }

    // Priority: WiFi > Mobile > Ethernet > VPN > Other
    // If multiple connections exist, return the most common one
    if (results.contains(ConnectivityResult.wifi)) {
      return ConnectivityResult.wifi;
    } else if (results.contains(ConnectivityResult.mobile)) {
      return ConnectivityResult.mobile;
    } else if (results.contains(ConnectivityResult.ethernet)) {
      return ConnectivityResult.ethernet;
    } else if (results.contains(ConnectivityResult.vpn)) {
      return ConnectivityResult.vpn;
    } else {
      return results.first; // Return first available connection
    }
  }
}
