import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  try {
    await setupWebDatabase();
  } catch (error) {
    stderr.writeln('Configurazione database Web fallita: $error');
    exitCode = 1;
  }
}

Future<void> setupWebDatabase() async {
  final project = Directory.current;
  final web = Directory.fromUri(project.uri.resolve('web/'));
  if (!web.existsSync()) {
    throw StateError(
      'Cartella web/ mancante. Esegui il comando dalla root dell’app Web.',
    );
  }

  final config = File.fromUri(
    project.uri.resolve('.dart_tool/package_config.json'),
  );
  final packages =
      (jsonDecode(await config.readAsString()) as Map)['packages'] as List;
  Uri packageRoot(String name) {
    final package = packages.cast<Map>().singleWhere(
      (entry) => entry['name'] == name,
    );
    final root = config.uri.resolve(package['rootUri'] as String);
    return root.path.endsWith('/') ? root : root.replace(path: '${root.path}/');
  }

  final workerSource = File.fromUri(
    packageRoot('drift').resolve('web/drift_worker.dart'),
  );
  final sqlitePubspec = File.fromUri(
    packageRoot('sqlite3').resolve('pubspec.yaml'),
  );
  final version = RegExp(
    r'^version:\s*(\S+)',
    multiLine: true,
  ).firstMatch(await sqlitePubspec.readAsString())?.group(1);
  if (version == null) {
    throw StateError('Versione del package sqlite3 non trovata.');
  }
  final sqliteUrl = Uri.https(
    'github.com',
    '/simolus3/sqlite3.dart/releases/download/sqlite3-$version/sqlite3.wasm',
  );

  final staging = await web.createTemp('.drift-');
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  try {
    final wasm = File.fromUri(staging.uri.resolve('sqlite3.wasm'));
    final request = await client.getUrl(sqliteUrl);
    final response = await request.close().timeout(const Duration(seconds: 30));
    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('HTTP ${response.statusCode}', uri: sqliteUrl);
    }
    await response.timeout(const Duration(seconds: 30)).pipe(wasm.openWrite());
    final contents = await wasm.open();
    try {
      final header = await contents.read(8);
      if (header.join(',') != '0,97,115,109,1,0,0,0') {
        throw FormatException('Modulo WebAssembly non valido', sqliteUrl);
      }
    } finally {
      await contents.close();
    }

    // The prebuilt worker may target an older version of sqlite3.
    final stagedWorker = File.fromUri(staging.uri.resolve('drift_worker.js'));
    final compile = await Process.run(Platform.resolvedExecutable, [
      '--suppress-analytics',
      'compile',
      'js',
      '-O2',
      '--no-source-maps',
      '--packages=${config.path}',
      '-o',
      stagedWorker.path,
      workerSource.path,
    ]);
    if (compile.exitCode != 0) {
      throw StateError(
        'Compilazione del worker Drift fallita.\n'
        '${compile.stdout}${compile.stderr}',
      );
    }
    await wasm.rename(web.uri.resolve('sqlite3.wasm').toFilePath());
    await stagedWorker.rename(web.uri.resolve('drift_worker.js').toFilePath());
  } finally {
    client.close(force: true);
    await staging.delete(recursive: true);
  }
}
