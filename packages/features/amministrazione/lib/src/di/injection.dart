import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import '../presentation/amministrazione_view/viewmodel/amministrazione_viewmodel.dart';

@InjectableInit.microPackage()
void generateAmministrazioneModule() {}

@module
abstract class AmministrazioneInjectionModule {
  @injectable
  AmministrazioneViewModel amministrazioneViewModel(
    OrganizationRepository organizationRepository,
    ConnectivityService connectivityService,
  ) => AmministrazioneViewModel(organizationRepository, connectivityService);

  // MASON: screen-viewmodels (amministrazione)
}
