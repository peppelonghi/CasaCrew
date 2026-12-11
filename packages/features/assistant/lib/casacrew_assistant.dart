/// Assistant: Platinotto (la chat), il Team (gli agenti) e l'AI sul dispositivo.
///
/// Dentro: domain (manager, interprete, Team, AI sul dispositivo), data
/// (repository, generatori, Gemini Nano) e presentation (chat, attività,
/// modifica agente, prova Nano). Il contratto letto da altre feature
/// (`CrewMember`, `CrewTaskKind`, `CrewRepository`) resta in casacrew_domain.
///
/// Verso fuori espone solo quello che serve alla app per collegarlo:
/// routing, coordinator, argomenti, DI, testi e l'avvio del download.
library;

export 'src/routing/assistant_routing_module.dart';
export 'src/routing/assistant_coordinator.dart';
export 'src/routing/crew_args.dart';
export 'src/domain/on_device_ai/prepare_on_device_ai.dart' show PrepareOnDeviceAi;
export 'src/di/injection.module.dart' show CasacrewAssistantPackageModule;
export 'l10n/assistant_localizations.dart';
