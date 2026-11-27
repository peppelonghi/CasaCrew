import 'package:equatable/equatable.dart';
import 'package:casacrew_core/casacrew_core.dart';

sealed class BaseWidgetState<T> extends Equatable {
  const BaseWidgetState();

  const factory BaseWidgetState.loading() = BaseWidgetStateLoading<T>;
  const factory BaseWidgetState.success(T data) = BaseWidgetStateSuccess<T>;
  const factory BaseWidgetState.error(CasacrewError<dynamic> error) =
      BaseWidgetStateError<T>;

  @override
  List<Object?> get props => [];
}

class BaseWidgetStateLoading<T> extends BaseWidgetState<T> {
  const BaseWidgetStateLoading();
}

class BaseWidgetStateSuccess<T> extends BaseWidgetState<T> {
  final T data;
  const BaseWidgetStateSuccess(this.data);

  @override
  List<Object?> get props => [data];
}

class BaseWidgetStateError<T> extends BaseWidgetState<T> {
  final CasacrewError<dynamic> error;
  const BaseWidgetStateError(this.error);

  @override
  List<Object?> get props => [error];
}
