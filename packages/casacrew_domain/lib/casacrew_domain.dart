/// casacrew_domain — domain layer.
///
/// Pure models and repository *contracts*. No Flutter UI, no infrastructure.
/// The data layer (casacrew_data) provides the implementations.
library;

// Re-export the functional primitives so features depend only on the domain.
export 'package:casacrew_common/casacrew_common.dart'
    show
        Result,
        Success,
        Failure,
        CasacrewError,
        GenericError,
        NoInvitation,
        ListingContract,
        PricePeriod;

// Session & authentication.
export 'domain/auth/auth_strategy.dart';
export 'domain/models/imported_listing.dart';
export 'domain/models/user_session.dart';
export 'domain/repositories/listing_import_repository.dart';
export 'domain/repositories/session_repository.dart';
export 'domain/models/graphic_template.dart';
export 'domain/models/social_publish_type.dart';
export 'domain/repositories/graphic_template_repository.dart';
export 'domain/models/draft.dart';
export 'domain/repositories/draft_repository.dart';
export 'domain/repositories/signature_repository.dart';
export 'domain/repositories/sync_repository.dart';
export 'domain/models/profile.dart';
export 'domain/repositories/profile_repository.dart';
export 'domain/models/calendar_event.dart';
export 'domain/repositories/calendar_repository.dart';
export 'domain/models/crew_member.dart';
export 'domain/models/crew_task.dart';
export 'domain/models/generated_text.dart';
export 'domain/generators/task_generator.dart';
export 'domain/generators/crew_task_runner.dart';
export 'domain/repositories/crew_repository.dart';
export 'domain/models/organization.dart';
export 'domain/repositories/organization_repository.dart';
export 'domain/models/invitation.dart';
export 'domain/repositories/invitation_repository.dart';

// Platinotto.
export 'domain/platinotto/chat_message.dart';
export 'domain/platinotto/platinotto_interpreter.dart';
export 'domain/platinotto/platinotto_manager.dart';
export 'domain/platinotto/platinotto_property.dart';
export 'domain/platinotto/platinotto_repository.dart';
export 'domain/platinotto/platinotto_request.dart';
export 'domain/platinotto/platinotto_state.dart';
export 'domain/platinotto/platinotto_step.dart';
export 'domain/platinotto/remote_interpretation.dart';
export 'domain/platinotto/task_interpretation.dart';
export 'domain/platinotto/topic_post.dart';
