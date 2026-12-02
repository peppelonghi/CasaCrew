import 'package:casacrew_core/casacrew_core.dart';

sealed class ProfileIntent extends UiIntent {
  const ProfileIntent();
}

class InitProfile extends ProfileIntent {
  const InitProfile();
}
