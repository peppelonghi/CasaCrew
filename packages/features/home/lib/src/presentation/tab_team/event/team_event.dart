import 'package:casacrew_core/casacrew_core.dart';

sealed class TeamIntent extends UiIntent {
  const TeamIntent();
}

class InitTeam extends TeamIntent {
  const InitTeam();
}
