/// casacrew_domain — domain layer.
///
/// Pure models and repository *contracts*. No Flutter UI, no infrastructure.
/// The data layer (casacrew_data) provides the implementations.
library;

// Re-export the functional primitives so features depend only on the domain.
export 'package:casacrew_common/casacrew_common.dart'
    show Result, Success, Failure, CasacrewError, GenericError, NoInvitation;

// Example pattern — replace with your real domain.
export 'domain/models/example_model.dart';
export 'domain/repositories/repo_example.dart';

// Session & authentication.
export 'domain/auth/auth_strategy.dart';
export 'domain/models/imported_listing.dart';
export 'domain/models/user_session.dart';
export 'domain/repositories/listing_import_repository.dart';
export 'domain/repositories/session_repository.dart';
export 'domain/models/graphic_template.dart';
export 'domain/repositories/graphic_template_repository.dart';
