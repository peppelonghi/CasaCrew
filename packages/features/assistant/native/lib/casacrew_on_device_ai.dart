/// AI sul dispositivo per Casacrew.
///
/// Oggi: Gemini Nano su Android (ML Kit GenAI), chiamato con i binding
/// generati da JNIgen (`tool/jnigen.dart` → `lib/src/nano_bindings.g.dart`).
/// Domani: Foundation Models su iOS. Altrove [createOnDeviceModel] restituisce
/// un modello che risponde [OnDeviceStatus.unsupported].
///
/// I binding usano dart:ffi, che sul web non c'è: per questo la creazione
/// passa da un import condizionale e il web non tocca mai `jni`.
library;

export 'src/on_device_model.dart';
export 'src/create_on_device_model.dart'
    if (dart.library.ffi) 'src/create_on_device_model_ffi.dart';
