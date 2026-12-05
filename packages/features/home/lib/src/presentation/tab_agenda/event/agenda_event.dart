import 'package:casacrew_core/casacrew_core.dart';

/// User intents for the Agenda tab.
sealed class AgendaIntent extends UiIntent {
  const AgendaIntent();
}

class InitAgenda extends AgendaIntent {
  const InitAgenda();
}

class AgendaRefreshRequested extends AgendaIntent {
  const AgendaRefreshRequested();
}

class AgendaLoadMoreRequested extends AgendaIntent {
  const AgendaLoadMoreRequested();
}

class AgendaConnectRequested extends AgendaIntent {
  const AgendaConnectRequested();
}

class AgendaDisconnectRequested extends AgendaIntent {
  const AgendaDisconnectRequested();
}
