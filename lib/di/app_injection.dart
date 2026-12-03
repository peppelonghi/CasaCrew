import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_data/casacrew_data.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';
// Required for injectable micro-package discovery.
// ignore: unused_import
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
    // MASON: feature-modules
  ],
)
Future<void> configureAppDependencies() async {
  await GetIt.I.initAppDependencies();
  // Database dell'utente collegato + sync automatico (docs/SYNC.md).
  await GetIt.I<SyncRepository>().start();
  GetIt.I<ShareLinkService>().start();
  // Cross-feature argument conversions go through NavigationArgsRegistry here,
  // so features never import each other.
}
