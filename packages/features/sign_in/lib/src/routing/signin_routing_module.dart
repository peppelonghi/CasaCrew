import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../presentation/signin_view/screen/signin_screen.dart';
import '../presentation/signin_view/viewmodel/signin_viewmodel.dart';
import '../presentation/sign_up/screen/sign_up_screen.dart';
import '../presentation/sign_up/viewmodel/sign_up_viewmodel.dart';

const String kSigninGraphName = 'signin';

@LazySingleton(as: NavigationGraph)
@Named(kSigninGraphName)
class SigninRoutingModule implements NavigationGraph {
  static const String pathSignin = '/signin';
  static final signinNode = GraphNode(
    path: pathSignin,
    builder: (context, routeContext) => ViewModelProvider<SigninViewModel>.withBuilder(
      create: () => GetIt.I<SigninViewModel>(),
      builder: (_, viewModel) => SigninScreen(viewModel: viewModel),
    ),
    isStartDestination: true,
  );
  static final signUpNode = GraphNode(
    path: '/signin/sign-up',
    builder: (context, routeContext) =>
        ViewModelProvider<SignUpViewModel>.withBuilder(
          create: () => GetIt.I<SignUpViewModel>(),
          builder: (_, viewModel) => SignUpScreen(viewModel: viewModel),
        ),
  );
  // MASON: screen-nodes (signin)

  @override
  List<GraphNode> get nodes => [
    signinNode,
    signUpNode,
    // MASON: screen-nodes-list (signin)
  ];

  @override
  ShellGraphBuilder? get shellBuilder => null;

  @override
  List<GraphNode> get rootNodes => const [];
}
