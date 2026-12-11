import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:jni/jni.dart';

import 'nano_bindings.g.dart';
import 'on_device_model.dart';

/// Gemini Nano su Android: chiama `NanoBridge.kt` con i binding JNIgen
/// (`nano_bindings.g.dart`), senza MethodChannel.
///
/// Le funzioni `suspend` di Kotlin arrivano come `Future`; le stringhe Java
/// ([JString]) si convertono e si rilasciano subito.
class AndroidOnDeviceModel implements OnDeviceModel {
  AndroidOnDeviceModel();

  late final NanoBridge _bridge = NanoBridge();

  @override
  Future<OnDeviceInfo> device() async {
    final model = _bridge.deviceModel().toDartString(releaseOriginal: true);
    return OnDeviceInfo(
      label: '$model · Android SDK ${_bridge.sdkInt()}',
      isEmulator: _bridge.isEmulator,
    );
  }

  @override
  Future<OnDeviceStatus> status() async {
    try {
      final name = (await _bridge.status()).toDartString(releaseOriginal: true);
      _log('status: $name');
      return OnDeviceStatus.values.firstWhere(
        (s) => s.name == name,
        orElse: () => OnDeviceStatus.unavailable,
      );
    } catch (e) {
      _log('status: $e');
      return OnDeviceStatus.unavailable;
    }
  }

  @override
  Stream<OnDeviceDownloadEvent> download() {
    final controller = StreamController<OnDeviceDownloadEvent>();
    void add(OnDeviceDownloadEvent event) {
      _log(
        'download: ${event.phase.name}'
        '${event.bytes == null ? '' : ' ${event.bytes} byte'}'
        '${event.error == null ? '' : ' ${event.error}'}',
      );
      if (!controller.isClosed) controller.add(event);
    }

    // Kotlin chiama questi metodi a ogni passo; `$async: true` perché
    // Kotlin non resti fermo ad aspettare Dart.
    final listener = DownloadListener.implement(
      $DownloadListener(
        onStarted: () => add(
          const OnDeviceDownloadEvent(OnDeviceDownloadPhase.started),
        ),
        onStarted$async: true,
        onProgress: (bytes) => add(
          OnDeviceDownloadEvent(OnDeviceDownloadPhase.progress, bytes: bytes),
        ),
        onProgress$async: true,
        onCompleted: () => add(
          const OnDeviceDownloadEvent(OnDeviceDownloadPhase.completed),
        ),
        onCompleted$async: true,
        onFailed: (message) => add(
          OnDeviceDownloadEvent(
            OnDeviceDownloadPhase.failed,
            error: message.toDartString(releaseOriginal: true),
          ),
        ),
        onFailed$async: true,
      ),
    );

    _bridge
        .download(listener)
        .catchError((Object e) {
          add(
            OnDeviceDownloadEvent(
              OnDeviceDownloadPhase.failed,
              error: e.toString(),
            ),
          );
        })
        .whenComplete(() {
          listener.release();
          controller.close();
        });
    return controller.stream;
  }

  @override
  Future<OnDeviceResult> generate(
    String prompt, {
    double temperature = 0.7,
  }) async {
    final watch = Stopwatch()..start();
    final jPrompt = prompt.toJString();
    try {
      final text = (await _bridge.generate(jPrompt, temperature))
          .toDartString(releaseOriginal: true)
          .trim();
      _log('generate: ${watch.elapsedMilliseconds} ms, ${text.length} caratteri');
      return OnDeviceResult(text: text, elapsed: watch.elapsed);
    } catch (e) {
      // BUSY, quota, BACKGROUND_USE_BLOCKED…: l'eccezione Kotlin arriva qui.
      _log('generate: $e');
      return OnDeviceResult(text: '', elapsed: watch.elapsed, error: '$e');
    } finally {
      jPrompt.release();
    }
  }

  static void _log(String message) => debugPrint('Casacrew --> [Nano] $message');
}
