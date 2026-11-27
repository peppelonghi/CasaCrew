import 'package:equatable/equatable.dart';
import '../base/failure.dart';

class UiState<T> extends Equatable {
  final bool isLoading;
  final CasacrewError<dynamic>? error;
  final T? data;

  const UiState({this.isLoading = false, this.error, this.data});

  factory UiState.initial() => const UiState();
  factory UiState.loading() => const UiState(isLoading: true);
  factory UiState.success(T data) => UiState(data: data);
  factory UiState.error(CasacrewError<dynamic> error) => UiState(error: error);

  UiState<T> toLoading() => copyWith(isLoading: true);

  UiState<T> toSuccess(T data) =>
      copyWith(isLoading: false, clearError: true, data: data);

  UiState<T> toError(CasacrewError<dynamic> error) =>
      copyWith(isLoading: false, error: error);

  UiState<R> map<R>(R Function(T data) transform) {
    return UiState<R>(
      isLoading: isLoading,
      error: error,
      data: data != null ? transform(data as T) : null,
    );
  }

  UiState<R> flatMap<R>(UiState<R> Function(T data) transform) {
    if (error != null) return UiState<R>.error(error!);
    if (isLoading) return UiState<R>.loading();
    if (data != null) return transform(data as T);
    return UiState<R>();
  }

  Future<UiState<R>> flatMapAsync<R>(
    Future<UiState<R>> Function(T data) transform,
  ) async {
    if (error != null) return UiState<R>.error(error!);
    if (isLoading) return UiState<R>.loading();
    if (data != null) return await transform(data as T);
    return UiState<R>();
  }

  bool get hasData => data != null;
  bool get hasError => error != null;

  UiState<T> copyWith({
    bool? isLoading,
    CasacrewError<dynamic>? error,
    bool clearError = false,
    T? data,
  }) {
    return UiState<T>(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [isLoading, error, data];
}
