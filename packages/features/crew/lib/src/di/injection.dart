import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';

import '../presentation/crew_member_edit/viewmodel/crew_member_edit_viewmodel.dart';
import '../presentation/crew_task/viewmodel/crew_task_viewmodel.dart';

@InjectableInit.microPackage()
void generateCrewModule() {}

@module
abstract class CrewInjectionModule {
  @injectable
  CrewTaskViewModel crewTaskViewModel(
    CrewRepository crewRepository,
    DraftRepository draftRepository,
    CrewTaskRunner runner,
    ConnectivityService connectivityService,
  ) => CrewTaskViewModel(crewRepository, draftRepository, runner, connectivityService);

  @injectable
  CrewMemberEditViewModel crewMemberEditViewModel(
    CrewRepository crewRepository,
    ConnectivityService connectivityService,
  ) => CrewMemberEditViewModel(crewRepository, connectivityService);
  // MASON: screen-viewmodels (crew)
}
