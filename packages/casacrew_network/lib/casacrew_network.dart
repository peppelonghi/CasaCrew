/// casacrew_network — remote infrastructure.
///
/// Dio + Retrofit clients and their DTOs. The data layer maps these DTOs into
/// domain models; nothing above the data layer imports this package directly.
library;

export 'package:dio/dio.dart' show DioException;
export 'package:supabase_flutter/supabase_flutter.dart';
export 'injection.module.dart' show CasacrewNetworkPackageModule;
export 'src/auth/auth_remote_data_source.dart';
export 'src/auth/auth_session_dto.dart';
export 'src/auth/supabase_auth_strategies.dart';
export 'src/config/app_environment.dart';
export 'src/config/network_config.dart';
export 'src/config/supabase_constants.dart';
export 'src/example/api/example_api_client.dart';
export 'src/example/dto/request/request_example_dto.dart';
export 'src/example/dto/response/response_example_dto.dart';
export 'src/scraping/api/listing_scraping_api_client.dart';
export 'src/scraping/dto/import_listing_request_dto.dart';
export 'src/scraping/scraped_listing_dto.dart';
