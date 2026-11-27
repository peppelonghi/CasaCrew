import 'package:injectable/injectable.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';

/// Example implementation of [RepoExample].
///
/// Shows the canonical data-layer flow: call the remote client, map the DTO to
/// a domain model, and normalize any error into a [Result]. Replace with your
/// real logic (and add local/cache sources as needed).
@LazySingleton(as: RepoExample)
class RepoExampleImpl implements RepoExample {
  final ExampleApiClient _client;

  RepoExampleImpl(this._client);

  @override
  Future<Result<ExampleModel>> getExample(String id) async {
    try {
      final dto = await _client.getExample(id);
      return Success(ExampleModel(id: dto.id, name: dto.name));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }
}
