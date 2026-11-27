import 'package:flutter/material.dart';

import 'app/app_providers.dart';
import 'app/casacrew_app.dart';
import 'di/app_injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureAppDependencies();

  runApp(
    configureRepositoryProviders(
      child: configureBlocProviders(child: const CasacrewApp()),
    ),
  );
}
