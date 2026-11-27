import 'package:flutter/foundation.dart';
import 'package:casacrew_core/casacrew_core.dart';

import 'base_test.dart';

/// Base dei test di ViewModel. La sottoclasse implementa solo
/// [createViewModel] e usa [vm].
///
/// [vm] è lazy: viene creato al primo uso, quindi dopo gli stub di
/// [setUpEach]. Ogni test ha un ViewModel nuovo, chiuso a fine test
/// (dentro `fakeAsync` chiudilo nel test: `vm.close(); async.flushMicrotasks();`).
/// [pump] crea il ViewModel se serve e fa girare il lavoro del costruttore
/// (es. l'intent iniziale).
abstract class ViewModelTest<
  VM extends BaseViewModel<UiState<Object?>, UiIntent>
>
    extends BaseTest {
  VM? _vm;

  @protected
  VM createViewModel();

  @protected
  VM get vm => _vm ??= createViewModel();

  @override
  @protected
  Future<void> pump([int rounds = 20]) {
    _vm ??= createViewModel();
    return super.pump(rounds);
  }

  @override
  @protected
  Future<void> tearDownEach() async {
    final viewModel = _vm;
    _vm = null;
    if (viewModel != null && !viewModel.isClosed) await viewModel.close();
    await super.tearDownEach();
  }
}
