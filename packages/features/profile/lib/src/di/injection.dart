import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import '../presentation/profile_view/viewmodel/profile_viewmodel.dart';

@InjectableInit.microPackage()
void generateProfileModule() {}

@module
abstract class ProfileInjectionModule {
  @injectable
  ProfileViewModel profileViewModel(
    ConnectivityService connectivityService,
  ) => ProfileViewModel(connectivityService);

  // MASON: screen-viewmodels (profile)
}
