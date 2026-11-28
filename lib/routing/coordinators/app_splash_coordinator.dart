import 'package:casacrew_home/casacrew_home.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_signin/casacrew_signin.dart';
import 'package:casacrew_splash/casacrew_splash.dart';

/// Maps the splash feature's startup destination at the app boundary.
@LazySingleton(as: SplashCoordinator)
class AppSplashCoordinator implements SplashCoordinator {
  AppSplashCoordinator();

  @override
  GraphNode getSignin() => SigninRoutingModule.signinNode;

  @override
  GraphNode getHomeDestination() => HomeRoutingModule.homeNode;
}
