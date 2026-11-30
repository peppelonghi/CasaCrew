import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'app/app_providers.dart';
import 'app/casacrew_app.dart';
import 'di/app_injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureAppDependencies();
  // Database dell'utente collegato + sync automatico (docs/SYNC.md).
  await GetIt.I<SyncRepository>().start();

  runApp(
    configureRepositoryProviders(
      child: configureBlocProviders(child: const CasacrewApp()),
    ),
  );
}
