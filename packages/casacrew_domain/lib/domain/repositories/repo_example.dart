import 'package:casacrew_core/casacrew_core.dart';
import '../models/example_model.dart';

/// Example repository *contract* (domain layer).
///
/// The implementation lives in the data layer (`RepoExampleImpl`). Operations
/// return a [Result] instead of throwing. Replace with your real repositories.
abstract class RepoExample {
  Future<Result<ExampleModel>> getExample(String id);
}
