import 'package:casacrew_assistant/src/data/team/crew_task_runner_impl.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockPropertyTextApiClient extends Mock implements PropertyTextApiClient {}

class MockDraftRepository extends Mock implements DraftRepository {}

void main() {
  test('live: ogni attività ha modello e AI', () {
    final runner = CrewTaskRunnerImpl.live(MockPropertyTextApiClient(), MockDraftRepository());
    expect(runner.kinds, CrewTaskKind.values.toSet());
    expect(runner.aiKinds, CrewTaskKind.values.toSet());
  });
}
