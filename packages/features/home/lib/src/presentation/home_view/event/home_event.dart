import 'package:casacrew_core/casacrew_core.dart';

sealed class HomeIntent extends UiIntent {
  const HomeIntent();
}

class InitHome extends HomeIntent {
  const InitHome();
}
