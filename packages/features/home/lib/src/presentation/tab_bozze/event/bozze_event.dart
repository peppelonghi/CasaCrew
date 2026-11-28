import 'package:casacrew_core/casacrew_core.dart';

sealed class BozzeIntent extends UiIntent {
  const BozzeIntent();
}

class InitBozze extends BozzeIntent {
  const InitBozze();
}
