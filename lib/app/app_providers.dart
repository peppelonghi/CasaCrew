import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import 'app_state/language_bloc.dart';
import 'app_state/theme_bloc.dart';

/// Global RepositoryProviders: the router-neutral contracts BaseScreen reads
/// with `context.read`.
Widget configureRepositoryProviders({required Widget child}) {
  return MultiRepositoryProvider(
    providers: [
      RepositoryProvider<NavigationExecutor>.value(
        value: GetIt.I<NavigationExecutor>(),
      ),
      RepositoryProvider<RouteVisibility>.value(
        value: GetIt.I<RouteVisibility>(),
      ),
    ],
    child: child,
  );
}

/// Global BlocProviders (theme + language).
Widget configureBlocProviders({required Widget child}) {
  return MultiBlocProvider(
    providers: [
      BlocProvider<ThemeBloc>(create: (_) => ThemeBloc()),
      BlocProvider<LanguageBloc>(create: (_) => LanguageBloc()),
    ],
    child: child,
  );
}
