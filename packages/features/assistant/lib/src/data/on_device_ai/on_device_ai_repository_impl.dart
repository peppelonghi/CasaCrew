import 'package:casacrew_on_device_ai/casacrew_on_device_ai.dart';
import 'package:injectable/injectable.dart';
import '../../domain/domain.dart';

/// [OnDeviceAiRepository] sopra il plugin `casacrew_on_device_ai`
/// (Gemini Nano su Android; altrove risponde «non disponibile»).
@LazySingleton(as: OnDeviceAiRepository)
class OnDeviceAiRepositoryImpl implements OnDeviceAiRepository {
  /// Il modello arriva dalla DI (`AssistantInjectionModule.onDeviceModel`):
  /// nei test si passa un modello finto.
  OnDeviceAiRepositoryImpl(this._model);

  final OnDeviceModel _model;

  @override
  Future<OnDeviceAiStatus> status() async => switch (await _model.status()) {
    OnDeviceStatus.available => OnDeviceAiStatus.available,
    OnDeviceStatus.downloadable => OnDeviceAiStatus.downloadable,
    OnDeviceStatus.downloading => OnDeviceAiStatus.downloading,
    OnDeviceStatus.unavailable ||
    OnDeviceStatus.unsupported => OnDeviceAiStatus.unavailable,
  };

  @override
  Future<void> download() async {
    // I passi del download li scrive già il plugin nei log:
    // qui aspettiamo solo che finisca.
    await _model.download().drain<void>();
  }
}
