// Genera i binding Dart delle classi Kotlin del plugin (NanoBridge e
// DownloadListener) in lib/src/nano_bindings.g.dart.
//
// Prima di lanciarlo:
//   1. flutter pub get (dalla root del progetto);
//   2. una build dell'app di esempio, così JNIgen trova le classi compilate e
//      le dipendenze Gradle (ML Kit, coroutine):
//        cd example && flutter build apk --release && cd ..
// Poi, dalla cartella del plugin:
//   dart run tool/jnigen.dart
// Va rilanciato ogni volta che cambia NanoBridge.kt.
import 'dart:io';

import 'package:jnigen/jnigen.dart';

Future<void> main() async {
  final packageRoot = Platform.script.resolve('../');
  final generator = JniGenerator(
    input: Input(
      classes: [
        'it.casacrew.casacrew_on_device_ai.NanoBridge',
        'it.casacrew.casacrew_on_device_ai.DownloadListener',
      ],
      // L'app di esempio: JNIgen ci lancia Gradle per trovare le classi
      // compilate del plugin e le dipendenze (ML Kit, coroutine).
      androidSdk: AndroidSdk(
        addGradleDeps: true,
        androidExample: packageRoot.resolve('example/'),
      ),
    ),
    output: Output(
      dart: DartOutput(
        path: packageRoot.resolve('lib/src/nano_bindings.g.dart'),
        structure: OutputStructure.singleFile,
      ),
    ),
  );
  await generator.generate();
}
