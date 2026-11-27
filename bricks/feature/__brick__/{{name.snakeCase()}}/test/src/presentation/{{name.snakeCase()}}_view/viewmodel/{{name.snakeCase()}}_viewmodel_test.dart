import 'package:{{project_name.snakeCase()}}_{{name.snakeCase()}}/src/presentation/{{name.snakeCase()}}_view/viewmodel/{{name.snakeCase()}}_viewmodel.dart';
import 'package:{{project_name.snakeCase()}}_test_utils/{{project_name.snakeCase()}}_test_utils.dart';

// Un test per ogni intent. Mock (mocktail) per repository/data source, modelli
// di dominio veri; verify(...).called(n) solo se la chiamata è il comportamento
// da provare.
class {{name.pascalCase()}}ViewModelTest extends ViewModelTest<{{name.pascalCase()}}ViewModel> {
  late MockConnectivityService connectivity;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
  }

  @override
  {{name.pascalCase()}}ViewModel createViewModel() => {{name.pascalCase()}}ViewModel(connectivity);

  @override
  void tests() {
    test('Init{{name.pascalCase()}} lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });
  }
}

void main() => {{name.pascalCase()}}ViewModelTest().run();
