import 'package:flutter/foundation.dart';

import 'android_on_device_model.dart';
import 'on_device_model.dart';
import 'unsupported_on_device_model.dart';

/// Piattaforme con dart:ffi: Gemini Nano su Android, «non supportato»
/// altrove (iOS avrà Foundation Models).
OnDeviceModel createOnDeviceModel() =>
    defaultTargetPlatform == TargetPlatform.android
    ? AndroidOnDeviceModel()
    : UnsupportedOnDeviceModel(defaultTargetPlatform.name);
