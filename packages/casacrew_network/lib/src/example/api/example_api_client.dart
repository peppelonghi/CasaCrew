import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../dto/request/request_example_dto.dart';
import '../dto/response/response_example_dto.dart';

part 'example_api_client.g.dart';

/// Example Retrofit client.
///
/// `baseUrl` is injected from [NetworkConfig] in `NetworkInjectionModule`.
/// Replace the endpoints with your real API. Run `dart run build_runner build --workspace` to generate
/// the `.g.dart` implementation.
@RestApi()
abstract class ExampleApiClient {
  factory ExampleApiClient(Dio dio, {String? baseUrl}) = _ExampleApiClient;

  @GET('/examples/{id}')
  Future<ResponseExampleDTO> getExample(@Path('id') String id);

  @POST('/examples')
  Future<ResponseExampleDTO> createExample(@Body() RequestExampleDTO request);
}
