import 'package:{{project_name.snakeCase()}}_core/{{project_name.snakeCase()}}_core.dart';
import '../event/{{name.snakeCase()}}_event.dart';
import '../uimodel/{{name.snakeCase()}}_state.dart';

class {{name.pascalCase()}}ViewModel
    extends BaseViewModel<UiState<{{name.pascalCase()}}Data>, {{name.pascalCase()}}Intent> {
  {{name.pascalCase()}}ViewModel(ConnectivityService connectivityService)
    : super(
        const UiState<{{name.pascalCase()}}Data>(
          isLoading: false,
          data: {{name.pascalCase()}}Data(),
        ),
        connectivityService,
      ) {
    dispatch(const Init{{name.pascalCase()}}());
  }

  @override
  void registerIntents() {
    onIntent<Init{{name.pascalCase()}}>((event, emit) async {
      // TODO: load the feature's initial data.
    });
  }
}
