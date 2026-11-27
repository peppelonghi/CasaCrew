import 'ui_state.dart';
import '../base/failure.dart';

/// Fixed state for entry-point screens. Always loading; no UI data.
final class EntryPointState extends UiState<void> {
  const EntryPointState() : super(isLoading: true, data: null);

  @override
  EntryPointState copyWith({
    bool? isLoading,
    CasacrewError<dynamic>? error,
    bool clearError = false,
    void data,
  }) => const EntryPointState();
}
