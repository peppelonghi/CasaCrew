import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import '../presentation/home_shell/viewmodel/home_shell_viewmodel.dart';
import '../presentation/home_view/viewmodel/home_viewmodel.dart';
import '../presentation/tab_bozze/viewmodel/bozze_viewmodel.dart';
import '../presentation/tab_studio/viewmodel/studio_viewmodel.dart';
import '../presentation/tab_team/viewmodel/team_viewmodel.dart';
import '../routing/home_coordinator.dart';

@InjectableInit.microPackage()
void generateHomeModule() {}

@module
abstract class HomeInjectionModule {
  @injectable
  HomeShellViewModel homeShellViewModel(
    ConnectivityService connectivityService,
    SessionRepository sessionRepository,
    HomeCoordinator coordinator,
  ) => HomeShellViewModel(connectivityService, sessionRepository, coordinator);

  @injectable
  HomeViewModel homeViewModel(
    ConnectivityService connectivityService,
  ) => HomeViewModel(connectivityService);

  @injectable
  TeamViewModel teamViewModel(
    ConnectivityService connectivityService,
  ) => TeamViewModel(connectivityService);

  @injectable
  StudioViewModel studioViewModel(
    ConnectivityService connectivityService,
    ListingImportRepository importRepository,
    GraphicTemplateRepository templateRepository,
  ) => StudioViewModel(connectivityService, importRepository, templateRepository);

  @injectable
  BozzeViewModel bozzeViewModel(
    ConnectivityService connectivityService,
  ) => BozzeViewModel(connectivityService);

  // MASON: screen-viewmodels (home)
}
