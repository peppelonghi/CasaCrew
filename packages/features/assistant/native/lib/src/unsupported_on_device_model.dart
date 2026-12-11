import 'on_device_model.dart';

/// Piattaforme senza modello sul dispositivo (web, iOS per ora, desktop).
class UnsupportedOnDeviceModel implements OnDeviceModel {
  const UnsupportedOnDeviceModel(this.platform);

  /// Nome della piattaforma, per la riga del dispositivo.
  final String platform;

  @override
  Future<OnDeviceInfo> device() async => OnDeviceInfo(label: platform);

  @override
  Future<OnDeviceStatus> status() async => OnDeviceStatus.unsupported;

  @override
  Stream<OnDeviceDownloadEvent> download() => Stream.value(
    const OnDeviceDownloadEvent(
      OnDeviceDownloadPhase.failed,
      error: 'unsupported',
    ),
  );

  @override
  Future<OnDeviceResult> generate(
    String prompt, {
    double temperature = 0.7,
  }) async => const OnDeviceResult(
    text: '',
    elapsed: Duration.zero,
    error: 'unsupported',
  );
}
