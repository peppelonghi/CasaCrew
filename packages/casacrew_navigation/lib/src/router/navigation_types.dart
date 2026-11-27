/// Operazioni che l’adapter può tradurre sul back stack o nel gestore URL.
enum NavigationType { push, go, pushReplacement, pop, external }

/// Argomenti tipizzati della destinazione; lo shell registra le conversioni tra feature.
abstract class NavigationArgs {
  const NavigationArgs();

  NavigationArgs copyWithQuery(Map<String, String> query) => this;

  String? resolvePath(String template) => null;
}

/// Valore restituito alla schermata chiamante quando la destinazione viene chiusa.
abstract class NavigationResult {
  final Object? data;
  const NavigationResult([this.data]);
}
