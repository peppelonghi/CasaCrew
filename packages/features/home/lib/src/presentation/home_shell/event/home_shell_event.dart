import 'package:casacrew_core/casacrew_core.dart';

enum HomeMoreDestination { agenda, materials, gallery, admin }

sealed class HomeShellIntent extends UiIntent {
  const HomeShellIntent();
}

class InitHomeShell extends HomeShellIntent {
  const InitHomeShell();
}

class OpenMoreMenuRequested extends HomeShellIntent {
  const OpenMoreMenuRequested();
}

class MoreMenuDestinationSelected extends HomeShellIntent {
  final HomeMoreDestination destination;

  const MoreMenuDestinationSelected(this.destination);
}

class LogoutRequested extends HomeShellIntent {
  const LogoutRequested();
}

sealed class HomeShellEffect extends UiEffect {
  const HomeShellEffect();
}

class ShowMoreMenuEffect extends HomeShellEffect {
  const ShowMoreMenuEffect();
}
