import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'src/config/app_environment.dart';
import 'src/config/network_config.dart';
import 'src/example/api/example_api_client.dart';
import 'src/scraping/api/listing_scraping_api_client.dart';

/// Build-time marker for this package's Injectable registrations.
@InjectableInit.microPackage()
void generateNetworkModule() {}

/// Shared [Dio] instance, [SupabaseClient], and Retrofit clients.
@module
abstract class NetworkInjectionModule {
  @lazySingleton
  Dio get dio => Dio()..interceptors.add(PrettyDioLogger());

  @preResolve
  @lazySingleton
  Future<SupabaseClient> get supabaseClient async {
    try {
      return Supabase.instance.client;
    } catch (_) {
      final instance = await Supabase.initialize(
        url: AppEnvironment.supabaseUrl,
        publishableKey: AppEnvironment.supabaseAnonKey,
      );
      return instance.client;
    }
  }

  @lazySingleton
  ExampleApiClient exampleApiClient(Dio dio) =>
      ExampleApiClient(dio, baseUrl: const NetworkConfig().baseUrl);

  @lazySingleton
  ListingScrapingApiClient listingScrapingApiClient(
    Dio dio,
    SupabaseClient supabase,
  ) {
    final edgeDio = Dio(dio.options)
      ..interceptors.addAll(dio.interceptors)
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            final token =
                supabase.auth.currentSession?.accessToken ??
                AppEnvironment.supabaseAnonKey;
            options.headers['apikey'] = AppEnvironment.supabaseAnonKey;
            options.headers['Authorization'] = 'Bearer $token';
            handler.next(options);
          },
        ),
      );
    return ListingScrapingApiClient(
      edgeDio,
      baseUrl: AppEnvironment.supabaseUrl,
    );
  }
}
