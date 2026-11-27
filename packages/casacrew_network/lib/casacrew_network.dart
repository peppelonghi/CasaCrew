/// casacrew_network — remote infrastructure.
///
/// Dio + Retrofit clients and their DTOs. The data layer maps these DTOs into
/// domain models; nothing above the data layer imports this package directly.
library;

export 'injection.module.dart' show CasacrewNetworkPackageModule;
export 'src/config/app_environment.dart';
export 'src/config/network_config.dart';
export 'src/example/api/example_api_client.dart';
export 'src/example/dto/request/request_example_dto.dart';
export 'src/example/dto/response/response_example_dto.dart';
