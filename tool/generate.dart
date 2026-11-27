/// Scaffold di codice conforme all'architettura di questo progetto (brick Mason).
///
///   ./generate feature <name>              # nuovo package feature (MVVM + DI + routing + l10n)
///   ./generate screen <name> -o <path>     # nuova schermata MVVM in una feature esistente
///   ./generate repository <name> [opzioni] # contratto di domain + implementazione in data
///
///   Opzioni di repository (senza opzioni e da terminale: domande interattive):
///     --simple       future semplici invece dello stream local-first
///     --no-local     niente Local DataSource (e niente Entity)
///     --no-remote    niente Remote DataSource (e niente DTO)
///     --cache        aggiunge una Cache DataSource
///     --no-dto / --no-entity
///     --model <Nome> nome del modello di dominio (default: PascalCase del nome)
///
///   ./generate agents [--ai claude,codex] [--no-tdd]  # crea o aggiorna gli agenti AI
///
///   --json  (qualsiasi comando) stdout = solo JSON con file creati/modificati,
///           TODO da completare e passi successivi. Usalo dagli agenti AI.
///
/// Si lancia con `./generate` (macOS, Linux) o `generate.bat` (Windows) dalla
/// root del progetto. I brick stanno in ./bricks e sono registrati in
/// ./mason.yaml. Usa solo dart:io e dart:convert: gira senza dipendenze.
library;

import 'dart:convert';
import 'dart:io';

// --------------------------------------------------------------- Motore comune
// Uguale nei progetti Flutter, KMP e Android: cambiano solo i comandi, in fondo.

/// Cartelle ignorate quando si confrontano i file prima e dopo `mason make`.
const _prunedDirectories = {
  '.git',
  'build',
  '.dart_tool',
  '.gradle',
  '.mason',
  '.idea',
  'node_modules',
  '.kotlin',
};

/// Con `--json` stdout contiene solo un oggetto JSON (file creati e
/// modificati, TODO, passi successivi): niente log da interpretare.
var _json = false;
late final Directory _tmp;

/// Gradle wrapper, da citare nei passi successivi.
final _gradlew = Platform.isWindows ? 'gradlew.bat' : './gradlew';

/// Interrompe il comando con un messaggio su stderr.
class _Exit implements Exception {
  final int code;
  final String message;

  const _Exit(this.message, [this.code = 1]);
}

Never _fail(String message) => throw _Exit(message);

Future<void> main(List<String> arguments) async {
  _json = arguments.contains('--json');
  final args = arguments.where((a) => a != '--json').toList();
  _tmp = Directory.systemTemp.createTempSync('generate_');
  try {
    if (!await _hasCommand('mason')) {
      _fail(
        '❌ Mason non trovato. Installa con: dart pub global activate mason_cli',
      );
    }
    await _registerBricks();
    exitCode = await _run(args);
  } on _Exit catch (e) {
    stderr.writeln(e.message);
    exitCode = e.code;
  } finally {
    _tmp.deleteSync(recursive: true);
  }
}

Future<bool> _hasCommand(String command) async {
  final result = await Process.run(
    Platform.isWindows ? 'where' : 'which',
    [command],
    runInShell: true,
  );
  return result.exitCode == 0;
}

void _validName(String? name) {
  if (name == null || !RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(name)) {
    _fail('Nome non valido (snake_case): ${name ?? ''}');
  }
}

/// Argomento in posizione [index], oppure null.
String? _arg(List<String> args, int index) =>
    index < args.length && args[index].isNotEmpty ? args[index] : null;

/// Scrive la configurazione di `mason make -c` e ne restituisce il percorso.
String _writeConfig(Map<String, Object> config) {
  final file = File('${_tmp.path}/config.json')
    ..writeAsStringSync(jsonEncode(config));
  return file.path;
}

/// `mason make` con input e output del terminale (domande comprese).
Future<int> _masonInteractive(List<String> masonArgs) async {
  final process = await Process.start(
    'mason',
    ['make', ...masonArgs],
    mode: ProcessStartMode.inheritStdio,
    runInShell: true,
  );
  return process.exitCode;
}

/// Esegue `mason make` e, con `--json`, riassume cosa è cambiato.
Future<int> _scaffold(
  String command,
  String name,
  List<String> next,
  List<String> masonArgs,
) async {
  if (!_json) {
    final code = await _masonInteractive(masonArgs);
    if (code != 0) return code;
    stdout.writeln('\nProssimi passi:');
    for (final step in next) {
      stdout.writeln('  - $step');
    }
    return 0;
  }

  final before = _snapshot();
  final process = await Process.start('mason', [
    'make',
    ...masonArgs,
    '--on-conflict',
    'overwrite',
  ], runInShell: true);
  // Nessuna domanda in modalità JSON: mason riceve subito la fine dell'input.
  await process.stdin.close();
  // Il log di mason va su stderr, così stdout resta solo JSON.
  final logs = [
    process.stdout.forEach(stderr.add),
    process.stderr.forEach(stderr.add),
  ];
  final ok = await process.exitCode == 0;
  await Future.wait(logs);

  final after = _snapshot();
  final created = [
    for (final path in after.keys)
      if (!before.containsKey(path)) path,
  ]..sort();
  final modified = [
    for (final path in after.keys)
      if (before.containsKey(path) && before[path] != after[path]) path,
  ]..sort();

  stdout.writeln(
    jsonEncode({
      'ok': ok,
      'command': command,
      'name': name,
      'created': created,
      'modified': modified,
      'todo': _todos(created),
      'next': ok ? next : <String>[],
    }),
  );
  return ok ? 0 : 1;
}

/// File del progetto con la data di modifica, percorsi con `/`.
Map<String, DateTime> _snapshot() {
  final files = <String, DateTime>{};
  void walk(Directory directory) {
    for (final entity in directory.listSync(followLinks: false)) {
      final name = entity.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
      if (entity is Directory) {
        if (!_prunedDirectories.contains(name)) walk(entity);
      } else if (entity is File) {
        files[_relative(entity.path)] = entity.statSync().modified;
      }
    }
  }

  walk(Directory('.'));
  return files;
}

String _relative(String path) {
  final normalized = path.replaceAll(r'\', '/');
  return normalized.startsWith('./') ? normalized.substring(2) : normalized;
}

/// Righe con `TODO` nei file creati: `percorso:riga:testo`.
List<String> _todos(List<String> files) {
  const maxLength = 140;
  final todos = <String>[];
  for (final path in files) {
    final List<String> lines;
    try {
      lines = File(path).readAsLinesSync();
    } catch (_) {
      continue; // file binario o non leggibile
    }
    for (var i = 0; i < lines.length; i++) {
      if (!lines[i].contains('TODO')) continue;
      final entry = '${i + 1}:${lines[i]}';
      todos.add(
        '$path:${entry.length > maxLength ? entry.substring(0, maxLength) : entry}',
      );
    }
  }
  return todos;
}

/// `./generate agents [--ai claude,codex] [--no-tdd]`: crea o aggiorna gli
/// agenti AI di questo progetto. Lo fa la CLI di Stackloom, così gli agenti
/// hanno sempre le regole della versione installata.
Future<int> _agents(List<String> options) async {
  final stackloom = _findStackloom();
  if (stackloom == null) {
    _fail(
      'Stackloom non trovato: imposta STACKLOOM_HOME con la cartella di '
      'Stackloom.',
    );
  }
  final process = await Process.start(
    'dart',
    [
      'tools/generate.dart',
      'agents',
      Directory.current.absolute.path,
      ...options,
    ],
    workingDirectory: stackloom,
    mode: ProcessStartMode.inheritStdio,
    runInShell: true,
  );
  return process.exitCode;
}

/// Cartella di Stackloom: `STACKLOOM_HOME`, altrimenti
/// `~/Desktop/work/stackloom`, come il wizard.
String? _findStackloom() {
  final home =
      Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'];
  final candidates = [
    Platform.environment['STACKLOOM_HOME'],
    if (home != null) '$home/Desktop/work/stackloom',
  ];
  for (final candidate in candidates) {
    if (candidate != null &&
        candidate.isNotEmpty &&
        File('$candidate/tools/generate.dart').existsSync()) {
      return candidate;
    }
  }
  return null;
}

// ------------------------------------------------------- Comandi (Flutter)

Future<void> _registerBricks() async {
  final result = await Process.run('mason', ['get'], runInShell: true);
  if (result.exitCode != 0) {
    _fail('Impossibile registrare i brick locali: controlla ./bricks/');
  }
}

Future<int> _run(List<String> args) async {
  switch (_arg(args, 0)) {
    case 'feature':
      final name =
          _arg(args, 1) ?? _fail('Uso: ./generate feature <name> [--json]');
      _validName(name);
      return _scaffold(
        'feature',
        name,
        [
          'Implementa la logica nei ViewModel (vedi i TODO)',
          'Completa il test del ViewModel in packages/features/$name/test/: un caso per intent',
          'Dichiara le destinazioni cross-feature nel Coordinator e implementale in lib/routing/coordinators/app_${name}_coordinator.dart',
          'cd packages/features/$name && flutter test',
        ],
        [
          'feature',
          '-c',
          _writeConfig({'name': name}),
          '-o',
          'packages/features',
        ],
      );
    case 'screen':
      final name =
          _arg(args, 1) ??
          _fail('Uso: ./generate screen <name> -o <path> [--json]');
      _validName(name);
      return _scaffold(
        'screen',
        name,
        [
          'Implementa la logica nel ViewModel (vedi i TODO)',
          'Completa il test del ViewModel: un caso per intent',
          'flutter test nel package della feature',
        ],
        ['screen', '-c', _writeConfig({'name': name}), ...args.skip(2)],
      );
    case 'repository':
      final name =
          _arg(args, 1) ??
          _fail('Uso: ./generate repository <name> [opzioni] [--json]');
      _validName(name);
      return _repository(name, args.skip(2).toList());
    case 'agents':
      return _agents(args.skip(1).toList());
    default:
      _fail(
        'Uso: ./generate feature|screen|repository <name> [--json] '
        'oppure ./generate agents [--ai <tool>]',
      );
  }
}

Future<int> _repository(String name, List<String> options) async {
  if (options.isEmpty && !_json && stdin.hasTerminal) {
    // Da terminale senza opzioni: domande interattive del brick.
    return _masonInteractive([
      'repository',
      '-c',
      _writeConfig({'name': name}),
    ]);
  }

  var reactive = true;
  var localDs = true;
  var remoteDs = true;
  var cacheDs = false;
  bool? dto;
  bool? entity;
  var model = '';
  for (var i = 0; i < options.length; i++) {
    switch (options[i]) {
      case '--simple':
        reactive = false;
      case '--no-local':
        localDs = false;
      case '--no-remote':
        remoteDs = false;
      case '--cache':
        cacheDs = true;
      case '--no-dto':
        dto = false;
      case '--no-entity':
        entity = false;
      case '--model':
        model = i + 1 < options.length ? options[++i] : '';
      default:
        _fail('Opzione sconosciuta: ${options[i]}');
    }
  }
  final hasDto = remoteDs && (dto ?? remoteDs);
  final hasEntity = localDs && (entity ?? localDs);
  if (model.isEmpty) {
    model = name
        .split('_')
        .where((part) => part.isNotEmpty)
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join();
  }

  return _scaffold(
    'repository',
    name,
    [
      "Completa i contratti e l'implementazione del repository (vedi i TODO)",
      if (hasDto || hasEntity)
        'Completa le mapping in packages/<project>_data/lib/src/mappers/${name}_mapper.dart',
      'Dopo aver cambiato DTO, Entity o annotazioni DI: dart run build_runner build --workspace --delete-conflicting-outputs',
    ],
    [
      'repository',
      '-c',
      _writeConfig({
        'name': name,
        'useReactivePattern': reactive,
        'hasLocalDatasource': localDs,
        'hasRemoteDatasource': remoteDs,
        'hasCacheDatasource': cacheDs,
        'hasDto': hasDto,
        'hasEntity': hasEntity,
        'domainModelName': model,
      }),
    ],
  );
}
