/// casacrew_data — data layer.
///
/// Implements the domain repository contracts by orchestrating the sources
/// (network, local). Maps DTOs/entities into domain models and returns Result.
library;

export 'injection.module.dart' show CasacrewDataPackageModule;
export 'src/auth/auth_strategy_factory_impl.dart';
export 'src/repositories/listing_import_repository_impl.dart';
export 'src/repositories/repo_example_impl.dart';
export 'src/repositories/session_repository_impl.dart';
export 'src/repositories/graphic_template_repository_impl.dart';
