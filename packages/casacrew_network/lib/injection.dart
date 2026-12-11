import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'src/calendar/api/google_calendar_api_client.dart';
import 'src/config/app_environment.dart';
import 'src/config/network_config.dart';
import 'src/property_text/api/property_text_api_client.dart';
import 'src/scraping/api/listing_scraping_api_client.dart';
import 'src/topic_post/api/topic_post_api_client.dart';

/// Build-time marker for this package's Injectable registrations.
@InjectableInit.microPackage()
void generateNetworkModule() {}

/// Shared [Dio] instance, [SupabaseClient] e i client delle Edge Function
/// (che usano `functions.invoke` del client Supabase).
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
  ListingScrapingApiClient listingScrapingApiClient(SupabaseClient supabase) =>
      ListingScrapingApiClient(supabase);

  @lazySingleton
  PropertyTextApiClient propertyTextApiClient(SupabaseClient supabase) =>
      PropertyTextApiClient(supabase);

  @lazySingleton
  TopicPostApiClient topicPostApiClient(SupabaseClient supabase) =>
      TopicPostApiClient(supabase);

  @lazySingleton
  GoogleSignIn get googleSignIn => GoogleSignIn.instance;

  @lazySingleton
  GoogleCalendarApiClient googleCalendarApiClient(Dio dio) =>
      GoogleCalendarApiClient(
        dio,
        baseUrl: const NetworkConfig.googleCalendar().versionedBaseUrl,
      );
}
