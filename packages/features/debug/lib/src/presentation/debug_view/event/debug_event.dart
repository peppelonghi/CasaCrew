import 'package:casacrew_core/casacrew_core.dart';

sealed class DebugIntent extends UiIntent {
  const DebugIntent();
}

class InitDebug extends DebugIntent {
  const InitDebug();
}

/// Apre la prova di Gemini Nano.
class DebugNanoProbeRequested extends DebugIntent {
  const DebugNanoProbeRequested();
}
