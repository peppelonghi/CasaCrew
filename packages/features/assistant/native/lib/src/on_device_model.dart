/// Stato del modello sul dispositivo.
enum OnDeviceStatus {
  available,
  downloadable,
  downloading,
  unavailable,

  /// Piattaforma senza modello sul dispositivo (oggi: tutto tranne Android).
  unsupported,
}

/// Un passo del download del modello.
enum OnDeviceDownloadPhase { started, progress, completed, failed }

class OnDeviceDownloadEvent {
  const OnDeviceDownloadEvent(this.phase, {this.bytes, this.error});

  final OnDeviceDownloadPhase phase;

  /// Byte scaricati finora (solo [OnDeviceDownloadPhase.progress]).
  final int? bytes;
  final String? error;
}

/// Il dispositivo su cui gira il modello.
class OnDeviceInfo {
  const OnDeviceInfo({required this.label, this.isEmulator = false});

  /// «Produttore Modello · Android SDK n», oppure la piattaforma.
  final String label;
  final bool isEmulator;
}

/// Un testo generato e quanto ci ha messo.
class OnDeviceResult {
  const OnDeviceResult({required this.text, required this.elapsed, this.error});

  final String text;
  final Duration elapsed;

  /// L'errore del modello (BUSY, quota, background…), se c'è.
  final String? error;
}

/// Il modello AI sul dispositivo. Implementazioni: Android (Gemini Nano,
/// binding JNIgen) e «non supportato» per le altre piattaforme.
abstract interface class OnDeviceModel {
  Future<OnDeviceInfo> device();

  Future<OnDeviceStatus> status();

  /// Scarica il modello e ne racconta i passi; lo stream finisce a download
  /// completato o fallito.
  Stream<OnDeviceDownloadEvent> download();

  Future<OnDeviceResult> generate(String prompt, {double temperature = 0.7});
}
