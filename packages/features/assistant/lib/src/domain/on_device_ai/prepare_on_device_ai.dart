import 'package:casacrew_core/casacrew_core.dart'
    show ConnectivityService, casacrewPrint;

import '../domain.dart';

/// Use case di avvio (splash): se il telefono è compatibile, il modello
/// non c'è ancora e siamo su Wi-Fi, avvia il download in silenzio.
///
/// Gira una sola volta per avvio e non lancia mai errori: chi lo chiama
/// non deve aspettarlo (`unawaited(prepareOnDeviceAi())`).
class PrepareOnDeviceAi {
  PrepareOnDeviceAi(this._repository, this._connectivity);

  final OnDeviceAiRepository _repository;
  final ConnectivityService _connectivity;
  Future<void>? _running;

  /// Chiamate successive restituiscono lo stesso lavoro.
  Future<void> call() => _running ??= _run();

  Future<void> _run() async {
    try {
      final status = await _repository.status();
      if (status != OnDeviceAiStatus.downloadable) {
        _log('niente da fare (${status.name})');
        return;
      }
      if (!await _connectivity.isOnWifi()) {
        _log('da scaricare ma non su Wi-Fi: rimando');
        _running = null; // una prossima chiamata riprova
        return;
      }
      _log('avvio download');
      await _repository.download();
      _log('download finito');
    } catch (e) {
      _log('errore: $e');
    }
  }

  void _log(String message) => casacrewPrint('[OnDeviceAi] $message');
}
