import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';

import 'crew_task_runner_impl.dart';
import '../../domain/domain.dart';

/// Registra nella DI il [CrewTaskRunner] con modello e AI per tutte le
/// attività: chi scrive il testo lo sceglie il consulente nella schermata
/// Attività. Le feature ricevono solo il contratto del dominio.
@module
abstract class CrewDataModule {
  @lazySingleton
  CrewTaskRunner crewTaskRunner(
    PropertyTextApiClient api,
    DraftRepository drafts,
  ) => CrewTaskRunnerImpl.live(api, drafts);
}
