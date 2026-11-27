import 'package:{{project_name.snakeCase()}}_core/{{project_name.snakeCase()}}_core.dart';

sealed class {{name.pascalCase()}}Intent extends UiIntent {
  const {{name.pascalCase()}}Intent();
}

class Init{{name.pascalCase()}} extends {{name.pascalCase()}}Intent {
  const Init{{name.pascalCase()}}();
}
