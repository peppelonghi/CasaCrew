import 'package:casacrew_home/casacrew_home.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_signin/casacrew_signin.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: SigninCoordinator)
class AppSigninCoordinator implements SigninCoordinator {
  AppSigninCoordinator();

  @override
  GraphNode getHomeDestination() => HomeRoutingModule.homeNode;
}
