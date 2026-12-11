import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_amministrazione/casacrew_amministrazione.dart';
import 'package:casacrew_debug/casacrew_debug.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/casacrew_home.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_assistant/casacrew_assistant.dart';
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
  GraphNode getCrewTaskDestination() => AssistantRoutingModule.crewTaskNode;

  @override
  GraphNode getCrewMemberEditDestination() => AssistantRoutingModule.crewMemberEditNode;

  @override
  Future<Draft?> openPlatinotto(BuildContext context) =>
      AssistantRoutingModule.openChat(context);
  // MASON: app-coordinator-destinations (home)
}
