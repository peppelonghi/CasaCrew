import 'dart:io';

import 'package:mason/mason.dart';

void run(HookContext context) {
  final name = (context.vars['name'] as String).snakeCase;
  final pascal = name.pascalCase;
  final project =
      ((context.vars['project_name'] as String?) ?? 'app').snakeCase;
  _writeViewModelTest(context.logger, project, name, pascal);

  if (_wireFeature(context.logger, name, pascal)) {
    final root = _findAppRoot(Directory.current.absolute);
    if (root != null) _codegen(root, context.logger);
    context.logger
      ..info('')
      ..success('Schermata $name registrata nel DI e nel routing della feature.');
    return;
  }

  context.logger
    ..info('')
    ..info('Schermata generata. Passi manuali rimanenti nella feature:')
    ..info('  1. DI (src/di/injection.dart):')
    ..info('     Importa il ViewModel e registra la factory nel modulo injectable.')
    ..info('  2. Routing (src/routing/*_routing_module.dart):')
    ..info('     static final ${name.camelCase}Node = GraphNode(')
    ..info("       path: '/<feature>/$name',")
    ..info('       builder: (context, routeContext) => ViewModelProvider<${pascal}ViewModel>.withBuilder(')
    ..info('         create: () => GetIt.I<${pascal}ViewModel>(),')
    ..info('         builder: (_, viewModel) => ${pascal}Screen(viewModel: viewModel),')
    ..info('       ),')
    ..info('     );')
    ..info('     Aggiungi il nodo a nodes e rilancia build_runner --workspace.');
}

// ------------------------------------------------- Collegamento alla feature

const _kViewModelsMarker = '// MASON: screen-viewmodels';
const _kNodesMarker = '// MASON: screen-nodes (';
const _kNodesListMarker = '// MASON: screen-nodes-list';

/// Registra il ViewModel nel modulo injectable della feature e aggiunge il
/// GraphNode al suo routing module, usando i marker del brick feature.
/// Non duplica nulla se rilanciato. Restituisce false se la feature non ha i
/// file o i marker attesi: in quel caso non tocca niente.
bool _wireFeature(Logger logger, String name, String pascal) {
  final output = Directory.current.absolute;
  final feature = _findPackageRoot(output);
  if (feature == null) return false;

  final injection = File('${feature.path}/lib/src/di/injection.dart');
  final routingDir = Directory('${feature.path}/lib/src/routing');
  final routing = routingDir.existsSync()
      ? routingDir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('_routing_module.dart'))
          .toList()
      : <File>[];
  if (!injection.existsSync() || routing.length != 1) {
    logger.warn('DI o routing module della feature non trovati: collega '
        'la schermata a mano.');
    return false;
  }
  final module = routing.single;
  var di = injection.readAsStringSync();
  var graph = module.readAsStringSync();
  if (!di.contains(_kViewModelsMarker) ||
      !graph.contains(_kNodesMarker) ||
      !graph.contains(_kNodesListMarker)) {
    logger.warn('Marker MASON mancanti in ${injection.path} o ${module.path}: '
        'collega la schermata a mano.');
    return false;
  }

  final screenDir = '${output.path}/$name';
  final camel = name.camelCase;
  final viewModelImport = _relative(injection.parent.path, '$screenDir/viewmodel');
  final screenImport = _relative(module.parent.path, '$screenDir/screen');
  final routingViewModelImport =
      _relative(module.parent.path, '$screenDir/viewmodel');

  // DI: factory del ViewModel.
  di = _addImport(di, "import '$viewModelImport/${name}_viewmodel.dart';");
  if (!di.contains('${pascal}ViewModel ${camel}ViewModel(')) {
    di = _beforeLineWith(
      di,
      _kViewModelsMarker,
      '  @injectable\n'
      '  ${pascal}ViewModel ${camel}ViewModel(\n'
      '    ConnectivityService connectivityService,\n'
      '  ) => ${pascal}ViewModel(connectivityService);\n',
    );
  }

  // Routing: nodo della schermata, sotto il percorso della feature.
  graph = _addImport(graph, "import '$screenImport/${name}_screen.dart';");
  graph = _addImport(
    graph,
    "import '$routingViewModelImport/${name}_viewmodel.dart';",
  );
  final featurePath = RegExp(r"static const String path\w+ = '([^']+)';")
          .firstMatch(graph)
          ?.group(1) ??
      '';
  if (!graph.contains('${camel}Node = GraphNode(')) {
    graph = _beforeLineWith(
      graph,
      _kNodesMarker,
      '  static final ${camel}Node = GraphNode(\n'
      "    path: '$featurePath/${name.paramCase}',\n"
      '    builder: (context, routeContext) =>\n'
      '        ViewModelProvider<${pascal}ViewModel>.withBuilder(\n'
      '          create: () => GetIt.I<${pascal}ViewModel>(),\n'
      '          builder: (_, viewModel) => ${pascal}Screen(viewModel: viewModel),\n'
      '        ),\n'
      '  );\n',
    );
  }
  if (!RegExp('^\\s*${camel}Node,\$', multiLine: true).hasMatch(graph)) {
    graph = _beforeLineWith(graph, _kNodesListMarker, '    ${camel}Node,\n');
  }

  injection.writeAsStringSync(di);
  module.writeAsStringSync(graph);
  logger
    ..info('Registrato ${pascal}ViewModel in ${injection.path}')
    ..info('Aggiunto ${camel}Node in ${module.path}');
  return true;
}

/// Inserisce [text] prima della riga che contiene [marker].
String _beforeLineWith(String source, String marker, String text) {
  final index = source.indexOf(marker);
  final lineStart = source.lastIndexOf('\n', index) + 1;
  return source.replaceRange(lineStart, lineStart, text);
}

/// Aggiunge l'import dopo l'ultimo import del file, se manca.
String _addImport(String source, String import) {
  if (source.contains(import)) return source;
  final imports = RegExp(r'^import .+;$', multiLine: true).allMatches(source);
  if (imports.isEmpty) return '$import\n$source';
  final end = imports.last.end;
  return source.replaceRange(end, end, '\n$import');
}

/// Scrive `<feature>/test/<percorso>/<name>/viewmodel/<name>_viewmodel_test.dart`
/// (il brick genera solo dentro `-o`, cioè sotto `lib/`) e aggiunge
/// `<project>_test_utils` ai dev_dependencies delle feature che non lo hanno.
void _writeViewModelTest(
    Logger logger, String project, String name, String pascal) {
  final output = Directory.current.absolute;
  final feature = _findPackageRoot(output);
  if (feature == null) {
    logger.warn('Package della feature non trovato: ${pascal}ViewModelTest non generato.');
    return;
  }
  final lib = '${feature.path}/lib/';
  final outPath = '${output.path}/';
  if (!outPath.startsWith(lib)) {
    logger.warn('-o non è dentro lib/ della feature: ${pascal}ViewModelTest non generato.');
    return;
  }
  final rel = outPath.substring(lib.length); // es. src/presentation/
  final pubspec = File('${feature.path}/pubspec.yaml');
  final package = RegExp(r'^name:\s*(\S+)\s*$', multiLine: true)
      .firstMatch(pubspec.readAsStringSync())
      ?.group(1);
  if (package == null) {
    logger.warn('name: mancante in ${pubspec.path}: ${pascal}ViewModelTest non generato.');
    return;
  }

  final test = File('${feature.path}/test/$rel$name/viewmodel/${name}_viewmodel_test.dart');
  if (!test.existsSync()) {
    test.parent.createSync(recursive: true);
    test.writeAsStringSync(_testSource(project, package, '$rel$name', name, pascal));
    logger.info('Creato ${test.path}');
  }
  _ensureTestUtils(logger, pubspec, project, feature);
}

String _testSource(
        String project, String package, String dir, String name, String pascal) =>
    """import 'package:$package/$dir/viewmodel/${name}_viewmodel.dart';
import 'package:${project}_test_utils/${project}_test_utils.dart';

// Un test per ogni intent. Mock (mocktail) per repository/data source, modelli
// di dominio veri; verify(...).called(n) solo se la chiamata è il comportamento
// da provare.
class ${pascal}ViewModelTest extends ViewModelTest<${pascal}ViewModel> {
  late MockConnectivityService connectivity;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
  }

  @override
  ${pascal}ViewModel createViewModel() => ${pascal}ViewModel(connectivity);

  @override
  void tests() {
    test('Init$pascal lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });
  }
}

void main() => ${pascal}ViewModelTest().run();
""";

void _ensureTestUtils(
    Logger logger, File pubspec, String project, Directory feature) {
  var source = pubspec.readAsStringSync();
  if (source.contains('${project}_test_utils:')) return;
  final appRoot = _findAppRoot(feature);
  final utils = appRoot == null
      ? null
      : Directory('${appRoot.path}/packages/${project}_test_utils');
  if (utils == null || !utils.existsSync()) {
    logger.warn('Package ${project}_test_utils assente: il test non compilerà '
        'finché non lo aggiungi (vedi AGENTS.md, sezione Test).');
    return;
  }
  final entry = '  ${project}_test_utils:\n'
      '    path: ${_relative(feature.path, utils.path)}\n';
  source = source.contains('\ndev_dependencies:\n')
      ? source.replaceFirst('\ndev_dependencies:\n', '\ndev_dependencies:\n$entry')
      : '${source.trimRight()}\ndev_dependencies:\n$entry';
  pubspec.writeAsStringSync(source);
  logger.info('Aggiunto ${project}_test_utils ai dev_dependencies di ${pubspec.path}. '
      'Rilancia flutter pub get.');
}

Directory? _findPackageRoot(Directory from) {
  var dir = from;
  while (true) {
    if (File('${dir.path}/pubspec.yaml').existsSync()) return dir;
    final parent = dir.parent;
    if (parent.path == dir.path) return null;
    dir = parent;
  }
}

Directory? _findAppRoot(Directory from) {
  var dir = from;
  while (true) {
    final pubspec = File('${dir.path}/pubspec.yaml');
    if (pubspec.existsSync() &&
        pubspec.readAsStringSync().contains('# MASON: feature-deps')) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) return null;
    dir = parent;
  }
}

/// Percorso relativo POSIX da [from] a [to] (entrambi assoluti).
String _relative(String from, String to) {
  final a = Uri.directory(from).pathSegments.where((s) => s.isNotEmpty).toList();
  final b = Uri.directory(to).pathSegments.where((s) => s.isNotEmpty).toList();
  var i = 0;
  while (i < a.length && i < b.length && a[i] == b[i]) {
    i++;
  }
  return [...List.filled(a.length - i, '..'), ...b.sublist(i)].join('/');
}

// ---------------------------------------------------------------- Codegen

/// build_runner in due passi, come alla creazione del progetto e delle
/// feature: prima i moduli injectable dei package, poi la configurazione DI
/// dell'app, che li scopre solo se esistono. Se fallisce i file generati
/// restano: lo segnala e basta.
bool _codegen(Directory root, Logger logger) {
  const build = [
    'run',
    'build_runner',
    'build',
    '--workspace',
    '--delete-conflicting-outputs',
  ];
  final ok =
      _run(
        'dart',
        [...build, '--build-filter=package:*/**/*.module.dart'],
        root.path,
        logger,
      ) &&
      () {
        final appConfig = File('${root.path}/lib/di/app_injection.config.dart');
        if (appConfig.existsSync()) appConfig.deleteSync();
        return _run('dart', build, root.path, logger);
      }();
  if (!ok) {
    logger.warn(
      'Codegen non riuscito: correggi gli errori e rilancia '
      'dart run build_runner build --workspace --delete-conflicting-outputs',
    );
  }
  return ok;
}

bool _run(String command, List<String> args, String cwd, Logger logger) {
  final progress = logger.progress('$command ${args.join(' ')}');
  final result =
      Process.runSync(command, args, workingDirectory: cwd, runInShell: true);
  if (result.exitCode != 0) {
    progress.fail('${result.stdout}\n${result.stderr}');
    return false;
  }
  progress.complete();
  return true;
}
