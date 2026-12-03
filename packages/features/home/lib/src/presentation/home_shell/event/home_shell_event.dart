import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

enum HomeMoreDestination { agenda, materials, gallery, admin, debug }

sealed class HomeShellIntent extends UiIntent {
  const HomeShellIntent();
}

class InitHomeShell extends HomeShellIntent {
  const InitHomeShell();
}

class HomeShellProfileSynced extends HomeShellIntent {
  final Profile? profile;

  const HomeShellProfileSynced(this.profile);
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

class ProfilePressed extends HomeShellIntent {
  const ProfilePressed();
}

sealed class HomeShellEffect extends UiEffect {
  const HomeShellEffect();
}

class ShowMoreMenuEffect extends HomeShellEffect {
  const ShowMoreMenuEffect();
}
