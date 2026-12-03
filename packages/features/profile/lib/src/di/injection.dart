import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';

import '../presentation/profile_view/viewmodel/profile_viewmodel.dart';

@InjectableInit.microPackage()
void generateProfileModule() {}

@module
abstract class ProfileInjectionModule {
  @injectable
  ProfileViewModel profileViewModel(
    ConnectivityService connectivityService,
    ProfileRepository profileRepository,
    SignatureRepository signatureRepository,
  ) => ProfileViewModel(
    connectivityService,
    profileRepository,
    signatureRepository,
  );

  // MASON: screen-viewmodels (profile)
}
