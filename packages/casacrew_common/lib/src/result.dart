import 'failure.dart';

sealed class Result<T> {
  const Result();

  factory Result.success(T data) = Success<T>;
  factory Result.failure(CasacrewError<dynamic> error) = Failure<T>;

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get dataOrNull => isSuccess ? (this as Success<T>).data : null;
  CasacrewError<dynamic>? get errorOrNull =>
      isFailure ? (this as Failure<T>).error : null;

  R fold<R>(
    R Function(T data) onSuccess,
    R Function(CasacrewError<dynamic> error) onFailure,
  ) {
    if (this is Success<T>) {
      return onSuccess((this as Success<T>).data);
    } else if (this is Failure<T>) {
      return onFailure((this as Failure<T>).error);
    }
    throw StateError('Result is neither Success nor Failure');
  }

  Result<R> map<R>(R Function(T data) transform) {
    if (this is Success<T>) {
      return Result.success(transform((this as Success<T>).data));
    } else {
      return Result.failure((this as Failure<T>).error);
    }
  }

  Result<R> flatMap<R>(Result<R> Function(T data) transform) {
    if (this is Success<T>) {
      return transform((this as Success<T>).data);
    } else {
      return Result.failure((this as Failure<T>).error);
    }
  }

  Future<Result<R>> flatMapAsync<R>(
    Future<Result<R>> Function(T data) transform,
  ) async {
    if (this is Success<T>) {
      return await transform((this as Success<T>).data);
    } else {
      return Result.failure((this as Failure<T>).error);
    }
  }
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);

  @override
  String toString() => 'Success(data: $data)';
}

class Failure<T> extends Result<T> {
  final CasacrewError<dynamic> error;
  const Failure(this.error);

  @override
  String toString() => 'Failure(error: ${error.message})';
}

extension FutureSafeCall<T> on Future<T> {
  Future<Result<T>> safeCall({
    required CasacrewError<dynamic> Function(dynamic error) onError,
  }) async {
    try {
      final res = await this;
      return Result.success(res);
    } catch (e) {
      return Result.failure(onError(e));
    }
  }
}
