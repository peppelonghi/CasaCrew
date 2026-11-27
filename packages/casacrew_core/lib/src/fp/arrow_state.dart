// Re-export fpdart's State as ArrowState to avoid conflict with Flutter's State
import 'package:fpdart/fpdart.dart' as fpdart;

typedef ArrowState<S, A> = fpdart.State<S, A>;
