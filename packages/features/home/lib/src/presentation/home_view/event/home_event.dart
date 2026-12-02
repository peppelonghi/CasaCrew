import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

sealed class HomeIntent extends UiIntent {
  const HomeIntent();
}

class InitHome extends HomeIntent {
  const InitHome();
}

/// Invia le modifiche in attesa e scarica quelle fatte altrove.
class HomeRefreshRequested extends HomeIntent {
  const HomeRefreshRequested();
}

/// "Nuovo lavoro": apre lo Studio vuoto.
class HomeNewWorkRequested extends HomeIntent {
  const HomeNewWorkRequested();
}

/// "Riprendi": apre lo Studio sulla bozza.
class HomeDraftResumeRequested extends HomeIntent {
  final Draft draft;

  const HomeDraftResumeRequested(this.draft);
}

/// "Vedi tutte": va al tab Bozze.
class HomeShowAllDraftsRequested extends HomeIntent {
  const HomeShowAllDraftsRequested();
}
