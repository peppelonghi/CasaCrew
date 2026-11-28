/// Configurazione dell'ambiente (dev, staging, prod), scelta alla build:
///
///   flutter run --dart-define-from-file=env/dev.json
///   flutter build apk --dart-define-from-file=env/prod.json
///
/// I valori stanno in `env/<ambiente>.json`. Per un nuovo valore aggiungi la
/// chiave in tutti e tre i file e una costante qui sotto: mai URL o chiavi
/// scritti nel codice. Senza `--dart-define-from-file` valgono i default di dev.
class AppEnvironment {
  const AppEnvironment._();

  static const String name = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'dev',
  );

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api-dev.example.com',
  );

  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://your-project-dev.supabase.co',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'your-dev-supabase-anon-key',
  );

  static bool get isProd => name == 'prod';
}
