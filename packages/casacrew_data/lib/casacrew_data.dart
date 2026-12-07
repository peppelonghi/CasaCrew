/// casacrew_data — data layer.
///
/// Implements the domain repository contracts by orchestrating the sources
/// (network, local). Maps DTOs/entities into domain models and returns Result.
library;

export 'injection.module.dart' show CasacrewDataPackageModule;
export 'src/auth/auth_strategy_factory_impl.dart';
export 'src/repositories/listing_import_repository_impl.dart';
export 'src/repositories/session_repository_impl.dart';
export 'src/repositories/graphic_template_repository_impl.dart';
export 'src/repositories/draft_repository_impl.dart';
export 'src/repositories/signature_repository_impl.dart';
export 'src/sync/local_first_sync.dart';
export 'src/sync/sync_field.dart';
export 'src/sync/sync_issues.dart';
export 'src/sync/sync_mapper.dart';
export 'src/sync/three_way_merge.dart' show MergeResult, Merged, Conflicting, threeWayMerge;
export 'src/sync/sync_scheduler.dart';
export 'src/repositories/profile_repository_impl.dart';
export 'src/repositories/calendar_repository_impl.dart';
export 'src/repositories/crew_repository_impl.dart';
export 'src/repositories/organization_repository_impl.dart';
export 'src/repositories/invitation_repository_impl.dart';
