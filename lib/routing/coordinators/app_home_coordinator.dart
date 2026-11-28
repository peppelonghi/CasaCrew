import 'package:injectable/injectable.dart';
import 'package:casacrew_home/casacrew_home.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_signin/casacrew_signin.dart';

@LazySingleton(as: HomeCoordinator)
class AppHomeCoordinator implements HomeCoordinator {
  AppHomeCoordinator();

  @override
  GraphNode getSigninDestination() => SigninRoutingModule.signinNode;
  // MASON: app-coordinator-destinations (home)
}
