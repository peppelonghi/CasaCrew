import 'dart:io';

import 'package:mason/mason.dart';

void run(HookContext context) {
  final name = (context.vars['name'] as String).snakeCase;
  final pascal = name.pascalCase;
  final hasLocal = context.vars['hasLocalDatasource'] as bool;
  final hasRemote = context.vars['hasRemoteDatasource'] as bool;
  final hasCache = context.vars['hasCacheDatasource'] as bool;
  final hasDto = context.vars['hasDto'] as bool;
  final hasEntity = context.vars['hasEntity'] as bool;
  final useReactive = context.vars['useReactivePattern'] as bool;
  final project = ((context.vars['project_name'] as String?) ?? 'app').snakeCase;
  final model = ((context.vars['domainModelName'] as String?) ?? '').trim().isEmpty
      ? pascal
      : (context.vars['domainModelName'] as String).trim();

  context.logger
    ..info('')
    ..success('Repository generato con:')
    ..info('  Pattern: ${useReactive ? 'Stream (local-first)' : 'Future (simple)'}')
    ..info('  ✓ packages/${project}_domain/lib/domain/repositories/${name}_repository.dart');

  context.logger.info('  ✓ packages/${project}_data/lib/src/repositories/${name}_repository_impl.dart');

  if (hasLocal) {
    context.logger.info('  ✓ packages/${project}_data/lib/src/datasource/$name/${name}_local_datasource.dart');
  }

  if (hasRemote) {
    context.logger.info('  ✓ packages/${project}_data/lib/src/datasource/$name/${name}_remote_client.dart');
  }

  if (hasCache) {
    context.logger.info('  ✓ packages/${project}_data/lib/src/datasource/$name/${name}_cache_datasource.dart');
  }

  if (hasDto) {
    context.logger.info('  ✓ packages/${project}_network/lib/src/$name/dto/response/${name}_dto.dart');
  }

  if (hasEntity) {
    context.logger.info('  ✓ packages/${project}_local/lib/src/entity/${name}_entity.dart');
  }

  _wireRepository(
    context.logger,
    project: project,
    name: name,
    pascal: pascal,
    model: model,
    hasDto: hasDto,
    hasEntity: hasEntity,
  );

  _codegen(Directory.current.absolute, context.logger);

  context.logger
    ..info('')
    ..info('Repository registrato nel DI (injectable) ed esportato dai barrel.')
    ..info('Passi rimanenti:')
    ..info('  - Definisci i metodi nel contratto e implementali (vedi i TODO)');
  if (hasDto || hasEntity) {
    context.logger.info(
      '  - Completa le mapping in packages/${project}_data/lib/src/mappers/${name}_mapper.dart',
    );
  }
  context.logger.info(
    '  - Dopo aver cambiato DTO, Entity o annotazioni DI rilancia '
    'dart run build_runner build --workspace --delete-conflicting-outputs',
  );
}

// ------------------------------------------------ Collegamenti del repository

/// Crea il modello di dominio (se manca) e le mapping, poi esporta i nuovi
/// file dai barrel dei package. Non sovrascrive e non duplica niente.
void _wireRepository(
  Logger logger, {
  required String project,
  required String name,
  required String pascal,
  required String model,
  required bool hasDto,
  required bool hasEntity,
}) {
  final domain = 'packages/${project}_domain/lib';
  final data = 'packages/${project}_data/lib';
  final modelFile = 'domain/models/${model.snakeCase}.dart';

  _createIfMissing(logger, '$domain/$modelFile', '''
import 'package:equatable/equatable.dart';

/// Modello di dominio $model: immutabile e confrontabile per valore.
class $model extends Equatable {
  // TODO: aggiungi i campi del modello.
  const $model();

  @override
  List<Object?> get props => const [];
}
''');
  _exportFrom(logger, '$domain/${project}_domain.dart', modelFile);
  _exportFrom(
    logger,
    '$domain/${project}_domain.dart',
    'domain/repositories/${name}_repository.dart',
  );
  _exportFrom(
    logger,
    '$data/${project}_data.dart',
    'src/repositories/${name}_repository_impl.dart',
  );
  if (hasDto) {
    _exportFrom(
      logger,
      'packages/${project}_network/lib/${project}_network.dart',
      'src/$name/dto/response/${name}_dto.dart',
    );
  }
  if (hasEntity) {
    _exportFrom(
      logger,
      'packages/${project}_local/lib/${project}_local.dart',
      'src/entity/${name}_entity.dart',
    );
  }

  if (!hasDto && !hasEntity) return;
  final mapper = StringBuffer()
    ..writeln("import 'package:${project}_domain/${project}_domain.dart';");
  if (hasDto) {
    mapper.writeln("import 'package:${project}_network/${project}_network.dart';");
  }
  if (hasEntity) {
    mapper.writeln("import 'package:${project}_local/${project}_local.dart';");
  }
  mapper
    ..writeln()
    ..writeln('// Conversioni verso il modello di dominio [$model].')
    ..writeln('// Il repository le usa così: `dto.toDomain()`, `entity.toDomain()`.');
  for (final source in [if (hasDto) '${pascal}Dto', if (hasEntity) '${pascal}Entity']) {
    mapper
      ..writeln()
      ..writeln('extension ${source}Mapper on $source {')
      ..writeln('  // TODO: converti i campi di $source in $model.')
      ..writeln('  $model toDomain() =>')
      ..writeln("      throw UnimplementedError('Mapping $source -> $model da completare');")
      ..writeln('}');
  }
  _createIfMissing(logger, '$data/src/mappers/${name}_mapper.dart', mapper.toString());
}

void _createIfMissing(Logger logger, String path, String content) {
  final file = File(path);
  if (file.existsSync()) return;
  file
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(content);
  logger.info('  ✓ $path');
}

/// Aggiunge `export '<target>';` al barrel, dopo l'ultimo export, se manca.
void _exportFrom(Logger logger, String barrelPath, String target) {
  final barrel = File(barrelPath);
  if (!barrel.existsSync()) {
    logger.warn('Barrel $barrelPath non trovato: esporta $target a mano.');
    return;
  }
  final line = "export '$target';";
  final source = barrel.readAsStringSync();
  if (source.contains(line)) return;
  final exports = RegExp(r'^export .+;$', multiLine: true).allMatches(source);
  final updated = exports.isEmpty
      ? '${source.trimRight()}\n\n$line\n'
      : source.replaceRange(exports.last.end, exports.last.end, '\n$line');
  barrel.writeAsStringSync(updated);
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
