import 'package:injectable/injectable.dart';
import 'package:{{project_name.snakeCase()}}_core/{{project_name.snakeCase()}}_core.dart';
import '../presentation/{{name.snakeCase()}}_view/viewmodel/{{name.snakeCase()}}_viewmodel.dart';

@InjectableInit.microPackage()
void generate{{name.pascalCase()}}Module() {}

@module
abstract class {{name.pascalCase()}}InjectionModule {
  @injectable
  {{name.pascalCase()}}ViewModel {{name.camelCase()}}ViewModel(
    ConnectivityService connectivityService,
  ) => {{name.pascalCase()}}ViewModel(connectivityService);

  // MASON: screen-viewmodels ({{name.snakeCase()}})
}
