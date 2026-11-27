import 'dart:io';

import 'package:mason/mason.dart';

const _kDepsMarker = '# MASON: feature-deps';
const _kWorkspaceMarker = '# MASON: workspace-members';

void run(HookContext context) {
  final logger = context.logger;
  final snake = (context.vars['name'] as String).snakeCase;
  final pascal = snake.pascalCase;
  final project =
      ((context.vars['project_name'] as String?) ?? 'app').snakeCase;
  final root = _findAppRoot();
  if (root == null) {
    logger.warn('Root del progetto non trovata: registra la feature a mano.');
    return;
  }
  final pubspec = File('${root.path}/pubspec.yaml');
  var content = pubspec.readAsStringSync();
  if (!content.contains(_kWorkspaceMarker)) {
    throw StateError('Marker $_kWorkspaceMarker non trovato in pubspec.yaml');
  }
  if (!content.contains('  - packages/features/$snake\n')) {
    content = content.replaceFirst(
      '  $_kWorkspaceMarker',
      '  - packages/features/$snake\n  $_kWorkspaceMarker',
    );
  }
  if (!content.contains('  ${project}_$snake:')) {
    content = content.replaceFirst(
      '  $_kDepsMarker',
      '  ${project}_$snake:\n    path: packages/features/$snake\n  $_kDepsMarker',
    );
  }
  pubspec.writeAsStringSync(content);
  _generateAppCoordinator(root, project, snake, pascal, logger);
  _run('flutter', ['pub', 'get'], root.path, logger);
  _run(
      'flutter', ['gen-l10n'], '${root.path}/packages/features/$snake', logger);
  _run('dart', ['run', 'tool/generate_localizations.dart'], root.path, logger);
  const build = ['run', 'build_runner', 'build', '--workspace'];
  _run(
    'dart',
    [...build, '--build-filter=package:*/**/*.module.dart'],
    root.path,
    logger,
  );
  // Injectable scans the generated modules on disk, outside the build graph.
  // Drop the old app output so the second pass repeats discovery.
  final appConfig = File('${root.path}/lib/di/app_injection.config.dart');
  if (appConfig.existsSync()) appConfig.deleteSync();
  _run('dart', build, root.path, logger);
  logger.success('Feature $snake registrata in workspace, DI e l10n.');
}

Directory? _findAppRoot() {
  var dir = Directory.current;
  while (true) {
    final pubspec = File('${dir.path}/pubspec.yaml');
    if (pubspec.existsSync() &&
        pubspec.readAsStringSync().contains(_kDepsMarker)) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) return null;
    dir = parent;
  }
}

void _generateAppCoordinator(Directory root, String project, String snake,
    String pascal, Logger logger) {
  final file = File('${root.path}/lib/routing/coordinators/app_${snake}_coordinator.dart');
  if (file.existsSync()) return;
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(
    "import 'package:injectable/injectable.dart';\n"
    "import 'package:${project}_$snake/${project}_$snake.dart';\n"
    '\n'
    '@LazySingleton(as: ${pascal}Coordinator)\n'
    'class App${pascal}Coordinator implements ${pascal}Coordinator {\n'
    '  App${pascal}Coordinator();\n'
    '  // MASON: app-coordinator-destinations ($snake)\n'
    '}\n',
  );
  logger.info('Creato ${file.path}');
}

void _run(String command, List<String> args, String cwd, Logger logger) {
  final progress = logger.progress('$command ${args.join(' ')}');
  final result =
      Process.runSync(command, args, workingDirectory: cwd, runInShell: true);
  if (result.exitCode != 0) {
    progress.fail('${result.stdout}\n${result.stderr}');
    throw StateError('$command ${args.join(' ')} fallito');
  }
  progress.complete();
}
