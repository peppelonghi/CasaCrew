/// Stato del modello AI sul dispositivo (oggi Gemini Nano su Android).
enum OnDeviceAiStatus {
  /// Già scaricato, pronto.
  available,

  /// Telefono compatibile, modello da scaricare.
  downloadable,

  /// Download in corso (lo gestisce Android).
  downloading,

  /// Telefono non compatibile, emulatore, iOS, web.
  unavailable,
}

/// Il modello AI sul dispositivo. Il domain non sa che sotto ci sono
/// il plugin `casacrew_on_device_ai`, ML Kit e AICore.
abstract interface class OnDeviceAiRepository {
  Future<OnDeviceAiStatus> status();

  /// Scarica il modello; finisce a download completato o fallito.
  Future<void> download();
}
