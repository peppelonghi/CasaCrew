import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import '../presentation/draft_detail/viewmodel/draft_detail_viewmodel.dart';
import '../presentation/home_shell/viewmodel/home_shell_viewmodel.dart';
import '../presentation/tab_recent/viewmodel/recent_viewmodel.dart';
import '../presentation/tab_draft/viewmodel/draft_viewmodel.dart';
import '../presentation/tab_post/viewmodel/post_viewmodel.dart';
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
    ProfileRepository profileRepository,
    HomeCoordinator coordinator,
  ) => HomeShellViewModel(
    connectivityService,
    sessionRepository,
    profileRepository,
    coordinator,
  );

  @injectable
  RecentViewModel recentViewModel(
    ConnectivityService connectivityService,
    DraftRepository draftRepository,
    CrewRepository crewRepository,
    CalendarRepository calendarRepository,
  ) => RecentViewModel(
    connectivityService,
    draftRepository,
    crewRepository,
    calendarRepository,
  );

  @injectable
  TeamViewModel teamViewModel(
    CrewRepository crewRepository,
    HomeCoordinator coordinator,
    ConnectivityService connectivityService,
  ) => TeamViewModel(crewRepository, coordinator, connectivityService);

  @injectable
  StudioViewModel studioViewModel(
    ConnectivityService connectivityService,
    ListingImportRepository importRepository,
    GraphicTemplateRepository templateRepository,
    DraftRepository draftRepository,
    SignatureRepository signatureRepository,
    HomeCoordinator coordinator,
  ) => StudioViewModel(
    connectivityService,
    importRepository,
    templateRepository,
    draftRepository,
    signatureRepository,
    null,
    coordinator,
  );

  @injectable
  PostViewModel postViewModel(
    ConnectivityService connectivityService,
    GraphicTemplateRepository templateRepository,
    DraftRepository draftRepository,
    SignatureRepository signatureRepository,
    HomeCoordinator coordinator,
    TopicPostRepository topicPosts,
    CrewRepository crewRepository,
  ) => PostViewModel(
    connectivityService,
    templateRepository,
    draftRepository,
    signatureRepository,
    null,
    coordinator,
    topicPosts,
    crewRepository,
  );

  @injectable
  DraftViewModel draftViewModel(
    ConnectivityService connectivityService,
    DraftRepository draftRepository,
  ) => DraftViewModel(connectivityService, draftRepository);

  @injectable
  DraftDetailViewModel draftDetailViewModel(
    ConnectivityService connectivityService,
    DraftRepository draftRepository,
    CaptionWriter captionWriter,
    CrewRepository crewRepository,
  ) => DraftDetailViewModel(
    connectivityService,
    draftRepository,
    null,
    captionWriter,
    crewRepository,
  );

  // MASON: screen-viewmodels (home)
}
