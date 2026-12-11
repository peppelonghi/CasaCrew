/// casacrew_network — remote infrastructure.
///
/// Dio + Retrofit clients and their DTOs. The data layer maps these DTOs into
/// domain models; nothing above the data layer imports this package directly.
library;

export 'package:dio/dio.dart' show DioException, RequestOptions;
export 'package:supabase_flutter/supabase_flutter.dart';
export 'injection.module.dart' show CasacrewNetworkPackageModule;
export 'src/auth/auth_remote_data_source.dart';
export 'src/auth/auth_session_dto.dart';
export 'src/auth/google_native_login_client.dart';
export 'src/auth/google_sign_in_initializer.dart';
export 'src/auth/supabase_auth_strategies.dart';
export 'src/config/app_environment.dart';
export 'src/config/network_config.dart';
export 'src/config/supabase_constants.dart';
export 'src/scraping/api/listing_scraping_api_client.dart';
export 'src/property_text/api/property_text_api_client.dart';
export 'src/property_text/dto/property_text_dto.dart';
export 'src/topic_post/api/topic_post_api_client.dart';
export 'src/topic_post/dto/topic_post_dto.dart';
export 'src/auth/google_calendar_auth_client.dart';
export 'src/calendar/api/google_calendar_api_client.dart';
export 'src/calendar/dto/calendar_event_dto.dart';
export 'src/scraping/dto/import_listing_request_dto.dart';
export 'src/scraping/scraped_listing_dto.dart';
export 'src/draft/dto/response/draft_dto.dart';
export 'src/signature/dto/signature_dto.dart';
export 'src/sync/supabase_rejections.dart';
export 'src/sync/supabase_sync_remote_data_source.dart';
export 'src/sync/sync_remote_data_source.dart';
export 'src/sync/supabase_revision_sync_remote_data_source.dart';
export 'src/profile/dto/response/profile_dto.dart';
export 'src/organization/dto/response/organization_dto.dart';
export 'src/invitation/dto/response/invitation_dto.dart';
