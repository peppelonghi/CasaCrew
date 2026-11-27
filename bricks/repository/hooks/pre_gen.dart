import 'dart:io';

import 'package:mason/mason.dart';

const _kFeatureDepsMarker = '# MASON: feature-deps';

/// Resolves the host project's package prefix and injects it as `project_name`
/// so the templates render `<project_name>_core`, `<project_name>_navigation`,
/// etc. (instead of being hard-coded to any specific app).
///
/// The prefix is the `name:` of the nearest ancestor `pubspec.yaml` that carries
/// the app-shell marker (`# MASON: feature-deps`).
void run(HookContext context) {
  final logger = context.logger;
  final hasLocal = context.vars['hasLocalDatasource'] as bool;
  final hasRemote = context.vars['hasRemoteDatasource'] as bool;
  final hasCache = context.vars['hasCacheDatasource'] as bool;
  context.vars = {
    ...context.vars,
    'hasDto': hasRemote && (context.vars['hasDto'] as bool),
    'hasEntity': hasLocal && (context.vars['hasEntity'] as bool),
    'hasDatasource': hasLocal || hasRemote || hasCache,
    'hasLocalOrRemote': hasLocal || hasRemote,
  };
  final root = _findAppRoot();

  if (root == null) {
    logger.warn(
      'Root del progetto non trovata (nessun pubspec.yaml con '
      '"$_kFeatureDepsMarker"). Imposto project_name="app": correggi gli import '
      'generati a mano se il prefisso non è corretto.',
    );
    context.vars = {...context.vars, 'project_name': 'app'};
    return;
  }

  final name = _readPubspecName(root);
  if (name == null) {
    logger.warn('Impossibile leggere "name:" dal pubspec root. '
        'Imposto project_name="app".');
    context.vars = {...context.vars, 'project_name': 'app'};
    return;
  }

  context.vars = {...context.vars, 'project_name': name};
  logger.info('project_name rilevato dal pubspec root: $name');
}

Directory? _findAppRoot() {
  var dir = Directory.current;
  while (true) {
    final pubspec = File('${dir.path}${Platform.pathSeparator}pubspec.yaml');
    if (pubspec.existsSync() &&
        pubspec.readAsStringSync().contains(_kFeatureDepsMarker)) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) return null;
    dir = parent;
  }
}

String? _readPubspecName(Directory root) {
  final pubspec = File('${root.path}${Platform.pathSeparator}pubspec.yaml');
  final match = RegExp(r'^name:\s*(\S+)\s*$', multiLine: true)
      .firstMatch(pubspec.readAsStringSync());
  return match?.group(1);
}
