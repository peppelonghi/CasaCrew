import 'package:injectable/injectable.dart';
import 'package:casacrew_amministrazione/casacrew_amministrazione.dart';
import 'package:casacrew_crew/casacrew_crew.dart';
import 'package:casacrew_debug/casacrew_debug.dart';
import 'package:casacrew_home/casacrew_home.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_profile/casacrew_profile.dart';
import 'package:casacrew_signin/casacrew_signin.dart';

@LazySingleton(as: HomeCoordinator)
class AppHomeCoordinator implements HomeCoordinator {
  AppHomeCoordinator();

  @override
  GraphNode getSigninDestination() => SigninRoutingModule.signinNode;

  @override
  GraphNode getProfileDestination() => ProfileRoutingModule.profileNode;

  @override
  GraphNode getDebugDestination() => DebugRoutingModule.debugNode;

  @override
  GraphNode getAmministrazioneDestination() =>
      AmministrazioneRoutingModule.amministrazioneNode;
  @override
  GraphNode getCrewTaskDestination() => CrewRoutingModule.crewTaskNode;

  @override
  GraphNode getCrewMemberEditDestination() => CrewRoutingModule.crewMemberEditNode;
  // MASON: app-coordinator-destinations (home)
}
