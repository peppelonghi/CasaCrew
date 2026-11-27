import 'dart:async';

class ValueStream<T> {
  final _controller = StreamController<T>.broadcast();
  T? _last;

  Stream<T> get stream async* {
    if (_last != null) yield _last as T;
    yield* _controller.stream;
  }

  void add(T value) {
    _last = value;
    _controller.add(value);
  }

  void addError(Object e) => _controller.addError(e);

  T? get value => _last;
  bool get hasValue => _last != null;
}
