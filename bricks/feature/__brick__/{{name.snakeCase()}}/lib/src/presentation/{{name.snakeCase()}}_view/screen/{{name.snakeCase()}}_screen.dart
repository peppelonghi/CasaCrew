import 'package:flutter/material.dart';
import 'package:{{project_name.snakeCase()}}_design_system/{{project_name.snakeCase()}}_design_system.dart';
import 'package:{{project_name.snakeCase()}}_{{name.snakeCase()}}/l10n/{{name.snakeCase()}}_localizations.dart';
import '../event/{{name.snakeCase()}}_event.dart';
import '../uimodel/{{name.snakeCase()}}_state.dart';
import '../viewmodel/{{name.snakeCase()}}_viewmodel.dart';

class {{name.pascalCase()}}Screen
    extends BaseScreen<{{name.pascalCase()}}ViewModel, UiState<{{name.pascalCase()}}Data>, {{name.pascalCase()}}Intent> {
  {{name.pascalCase()}}Screen({
    super.key,
    required {{name.pascalCase()}}ViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         compactBuilder: (_, state, vm, _) {
           // Finché i dati non ci sono si vede solo il loader di BaseScreen.
           final data = state.data;
           if (data == null) return const SizedBox.shrink();
           return _{{name.pascalCase()}}ContentPhone(data: data, onIntent: vm.dispatch);
         },
       );
}

class _{{name.pascalCase()}}ContentPhone extends StatelessWidget {
  const _{{name.pascalCase()}}ContentPhone({required this.data, required this.onIntent});

  final {{name.pascalCase()}}Data data;

  /// Invia un intent al ViewModel: la schermata non riceve il ViewModel.
  final ValueChanged<{{name.pascalCase()}}Intent> onIntent;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: {{project_name.pascalCase()}}Text(
        ResourceTextUiModel<{{name.pascalCase()}}Localizations>(
          (l10n) => l10n.{{name.camelCase()}}Title,
        ),
      ),
    );
  }
}
