// Generato da Stackloom (brick ai_agents): regole di architettura verificate
// in CI, valide con o senza assistenti AI. Ruoli: docs/agents/.
//
//   cd packages/casacrew_test_utils && flutter test
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Root del progetto: i test girano dalla cartella del package.
final _root = Directory.current.parent.parent.path;
final _features = Directory('$_root/packages/features');

String _rel(String path) => path.substring(_root.length + 1);

Iterable<File> _dart(Directory dir) => dir.existsSync()
    ? dir
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart'))
          .where((f) => !f.path.endsWith('.g.dart'))
          .where((f) => !f.path.contains('/l10n/'))
    : const [];

Iterable<Directory> _featurePackages() => _features.existsSync()
    ? _features.listSync().whereType<Directory>()
    : const [];

/// Valori di stile o di layout scritti a mano: nelle feature si usano token e
/// componenti del design system (casacrew_design_system). Comprende misure
/// fisse (`width:`, `height:`, `size:`), vincoli (`BoxConstraints(maxWidth: …)`),
/// `Size(…)` e costanti numeriche locali (`static const double x = 12`).
final _hardcodedStyle = RegExp(
  r'Color\(0x|Colors\.|EdgeInsets\.\w+\(\s*\d|fontSize:\s*\d|'
  r'BorderRadius\.circular\(\s*\d|SizedBox\(\s*(width|height):\s*\d|'
  r'\b(width|height|size):\s*\d|'
  r'\b(min|max)(Width|Height):\s*\d|'
  r'\bSize\(\s*\d|'
  r'static\s+const\s+double\s+\w+\s*=\s*\d',
);

void main() {
  test('ogni ViewModel ha il suo test (stesso percorso, sotto test/)', () {
    final missing = <String>[];
    for (final pkg in _featurePackages()) {
      final lib = Directory('${pkg.path}/lib');
      for (final vm in _dart(lib).where((f) => f.path.endsWith('_viewmodel.dart'))) {
        final rel = vm.path.substring(lib.path.length);
        final test = File('${pkg.path}/test${rel.replaceFirst(RegExp(r'\.dart$'), '_test.dart')}');
        if (!test.existsSync()) missing.add('${_rel(vm.path)} → ${_rel(test.path)}');
      }
    }
    expect(missing, isEmpty, reason: 'ViewModel senza test:\n${missing.join('\n')}');
  });

  test('i test dei ViewModel estendono ViewModelTest', () {
    final wrong = [
      for (final pkg in _featurePackages())
        for (final t in _dart(Directory('${pkg.path}/test'))
            .where((f) => f.path.endsWith('_viewmodel_test.dart')))
          if (!RegExp(r'extends\s+ViewModelTest<').hasMatch(t.readAsStringSync()))
            _rel(t.path),
    ];
    expect(wrong, isEmpty, reason: 'Test che non estendono ViewModelTest:\n${wrong.join('\n')}');
  });

  test('le feature non scrivono stili a mano (solo design system)', () {
    final violations = <String>[];
    for (final pkg in _featurePackages()) {
      for (final f in _dart(Directory('${pkg.path}/lib'))) {
        final lines = f.readAsLinesSync();
        for (var i = 0; i < lines.length; i++) {
          if (_hardcodedStyle.hasMatch(lines[i])) {
            violations.add('${_rel(f.path)}:${i + 1}: ${lines[i].trim()}');
          }
        }
      }
    }
    expect(violations, isEmpty, reason: 'Usa i token del design system:\n${violations.join('\n')}');
  });

  test('le feature non dipendono da data, network o local', () {
    // casacrew_data mai. Network e local solo nel data del modulo che ha
    // domain e data propri (lib/src/data/, es. features/assistant): lì il
    // data parla con la rete come in casacrew_data. Presentation e domain
    // usano solo contratti.
    final data = RegExp(r'package:casacrew_data/');
    final infra = RegExp(r'package:casacrew_(network|local)/');
    final violations = [
      for (final pkg in _featurePackages())
        for (final f in _dart(Directory('${pkg.path}/lib')))
          for (final line in f.readAsLinesSync())
            if (line.trimLeft().startsWith('import') &&
                (data.hasMatch(line) ||
                    (infra.hasMatch(line) && !f.path.contains('/lib/src/data/'))))
              '${_rel(f.path)}: ${line.trim()}',
    ];
    expect(violations, isEmpty, reason: 'Le feature usano solo i contratti di domain:\n${violations.join('\n')}');
  });

  test('presentation e domain di una feature non importano il suo data', () {
    final violations = [
      for (final pkg in _featurePackages())
        for (final f in _dart(Directory('${pkg.path}/lib/src')))
          if (!f.path.contains('/lib/src/data/') && !f.path.contains('/lib/src/di/'))
            for (final line in f.readAsLinesSync())
              if (line.trimLeft().startsWith('import') &&
                  RegExp(r"(/src/data/|'(\.\./)+data/)").hasMatch(line))
                '${_rel(f.path)}: ${line.trim()}',
    ];
    expect(violations, isEmpty, reason: 'Dipendenze: presentation → domain ← data:\n${violations.join('\n')}');
  });
}
