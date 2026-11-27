import 'dart:io';

/// Collects the generated `*Localizations.delegate` of every workspace package
/// into `lib/l10n/app_localizations.g.dart`.
///
/// Run from the repo root: `dart run tool/generate_localizations.dart`
/// (after `flutter gen-l10n` in the features that own an `l10n.yaml`).
void main() {
  final delegateRe = RegExp(
    r'static const LocalizationsDelegate<(\w+)> delegate',
  );
  final nameRe = RegExp(r'^name:\s*(\S+)', multiLine: true);
  final workspaceRe = RegExp(r'^\s*-\s*(packages/\S+)\s*$', multiLine: true);

  final rootPubspec = File('pubspec.yaml').readAsStringSync();
  final entries = <({String import, String className})>[];

  for (final match in workspaceRe.allMatches(rootPubspec)) {
    final dir = Directory(match.group(1)!);
    final pubspec = File('${dir.path}/pubspec.yaml');
    final l10nDir = Directory('${dir.path}/lib/l10n');
    if (!pubspec.existsSync() || !l10nDir.existsSync()) continue;
    final packageName = nameRe.firstMatch(pubspec.readAsStringSync())!.group(1);
    for (final file in l10nDir.listSync().whereType<File>()) {
      if (!file.path.endsWith('_localizations.dart')) continue;
      final found = delegateRe.firstMatch(file.readAsStringSync());
      if (found == null) continue;
      final fileName = file.uri.pathSegments.last;
      entries.add((
        import: 'package:$packageName/l10n/$fileName',
        className: found.group(1)!,
      ));
    }
  }
  entries.sort((a, b) => a.import.compareTo(b.import));

  final out = StringBuffer()
    ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
    ..writeln('// Regenerate with: dart run tool/generate_localizations.dart')
    ..writeln()
    ..writeln("import 'package:flutter/widgets.dart';");
  for (final e in entries) {
    out.writeln("import '${e.import}';");
  }
  out
    ..writeln()
    ..writeln('const appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[');
  for (final e in entries) {
    out.writeln('  ${e.className}.delegate,');
  }
  out.writeln('];');

  File('lib/l10n/app_localizations.g.dart').writeAsStringSync(out.toString());
  stdout.writeln('Wrote ${entries.length} delegates.');
}
