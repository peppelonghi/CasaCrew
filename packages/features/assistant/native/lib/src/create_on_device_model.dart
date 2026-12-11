import 'on_device_model.dart';
import 'unsupported_on_device_model.dart';

/// Web (niente dart:ffi): sempre «non supportato», senza toccare `jni`.
OnDeviceModel createOnDeviceModel() =>
    const UnsupportedOnDeviceModel('web');
