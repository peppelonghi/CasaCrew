import 'package:casacrew_core/casacrew_core.dart';

sealed class AmministrazioneIntent extends UiIntent {
  const AmministrazioneIntent();
}

class InitAmministrazione extends AmministrazioneIntent {
  const InitAmministrazione();
}

class AmministrazioneEmailChanged extends AmministrazioneIntent {
  const AmministrazioneEmailChanged(this.email);

  final String email;
}

class AmministrazioneOrganizationSelected extends AmministrazioneIntent {
  const AmministrazioneOrganizationSelected(this.organizationId);

  final String? organizationId;
}

class AmministrazioneInviteSubmitted extends AmministrazioneIntent {
  const AmministrazioneInviteSubmitted();
}

class AmministrazioneBackRequested extends AmministrazioneIntent {
  const AmministrazioneBackRequested();
}
