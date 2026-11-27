import 'package:flutter/foundation.dart';

import '../base/failure.dart';
import '../base/ui_event.dart';

/// Segnala un errore alla presentazione senza dire come mostrarlo.
///
/// Il ViewModel possiede errore e callback; la base screen decide se usare
/// snackbar o dialog.
class FailureEffect implements UiEffect {
  final CasacrewError<dynamic> error;
  final VoidCallback? onDismissed;
  final VoidCallback? onRetry;

  const FailureEffect({required this.error, this.onDismissed, this.onRetry});
}
