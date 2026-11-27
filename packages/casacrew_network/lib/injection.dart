import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'src/config/network_config.dart';
import 'src/example/api/example_api_client.dart';

/// Build-time marker for this package's Injectable registrations.
@InjectableInit.microPackage()
void generateNetworkModule() {}

/// Shared [Dio] instance and the Retrofit clients.
@module
abstract class NetworkInjectionModule {
  @lazySingleton
  Dio get dio => Dio()..interceptors.add(PrettyDioLogger());

  @lazySingleton
  ExampleApiClient exampleApiClient(Dio dio) =>
      ExampleApiClient(dio, baseUrl: const NetworkConfig().baseUrl);
}
