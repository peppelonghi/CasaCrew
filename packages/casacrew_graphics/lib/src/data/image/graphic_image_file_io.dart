import 'dart:io';

import 'package:flutter/painting.dart';

ImageProvider localFileImage(String ref) => FileImage(
  ref.startsWith('file://') ? File.fromUri(Uri.parse(ref)) : File(ref),
);
