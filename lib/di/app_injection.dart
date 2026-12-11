import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_data/casacrew_data.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:casacrew_amministrazione/casacrew_amministrazione.dart';
import 'package:casacrew_assistant/casacrew_assistant.dart';
import 'package:casacrew_debug/casacrew_debug.dart';
import 'package:casacrew_home/casacrew_home.dart';
import 'package:casacrew_profile/casacrew_profile.dart';
import 'package:casacrew_signin/casacrew_signin.dart';
import 'package:casacrew_splash/casacrew_splash.dart';
// MASON: feature-imports

import '../app/share_link_service.dart';
import 'app_injection.config.dart';

/// Composition root: the infrastructure micro-packages are registered first
/// (core -> local -> network -> data); feature micro-packages are discovered
/// from `packages/`. Run `dart run build_runner build --workspace` after changes.
@InjectableInit(
  initializerName: 'initAppDependencies',
  generateForDir: ['lib'],
  preferRelativeImports: true,
  includeMicroPackages: true,
  rootDir: 'packages',
  externalPackageModulesBefore: [
    ExternalModule(CasacrewCorePackageModule),
    ExternalModule(CasacrewLocalPackageModule),
    ExternalModule(CasacrewNetworkPackageModule),
    ExternalModule(CasacrewDataPackageModule),
    ExternalModule(CasacrewAmministrazionePackageModule),
    ExternalModule(CasacrewAssistantPackageModule),
    ExternalModule(CasacrewDebugPackageModule),
    ExternalModule(CasacrewHomePackageModule),
    ExternalModule(CasacrewProfilePackageModule),
    ExternalModule(CasacrewSigninPackageModule),
    ExternalModule(CasacrewSplashPackageModule),
    // MASON: feature-modules
  ],
)
Future<void> configureAppDependencies() async {
  await GetIt.I.initAppDependencies();
  // Database dell'utente collegato + sync automatico (docs/SYNC.md).
  await GetIt.I<SyncRepository>().start();
  GetIt.I<ShareLinkService>().start();
  // Gemini Nano: download silenzioso su telefoni compatibili e su Wi-Fi
  // (modulo assistant). Parte durante la splash e non la blocca.
  unawaited(GetIt.I<PrepareOnDeviceAi>()());
  // Cross-feature argument conversions go through NavigationArgsRegistry here,
  // so features never import each other.
}
