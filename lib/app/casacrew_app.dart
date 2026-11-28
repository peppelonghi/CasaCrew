import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_it/get_it.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';

import '../l10n/app_localizations.g.dart';
import '../routing/app_router.dart';
import 'app_state/language_bloc.dart';
import 'app_state/theme_bloc.dart';

class CasacrewApp extends StatelessWidget {
  const CasacrewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return BlocBuilder<LanguageBloc, LanguageState>(
          builder: (context, langState) {
            return MaterialApp.router(
              title: 'Casacrew',
              debugShowCheckedModeBanner: false,
              scrollBehavior: const MaterialScrollBehavior().copyWith(
                dragDevices: {
                  PointerDeviceKind.touch,
                  PointerDeviceKind.mouse,
                  PointerDeviceKind.trackpad,
                  PointerDeviceKind.stylus,
                },
              ),
              themeMode: themeState.mode,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              locale: langState.currentLanguage,
              supportedLocales: const [Locale('it'), Locale('en')],
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
                ...appLocalizationsDelegates,
              ],
              routerConfig: GetIt.I<AppRouter>().router,
            );
          },
        );
      },
    );
  }
}
