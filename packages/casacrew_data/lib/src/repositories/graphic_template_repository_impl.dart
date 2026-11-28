import 'package:casacrew_common/casacrew_common.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';

import '../datasource/graphic_template/graphic_template_remote_client.dart';

/// Implementazione di [GraphicTemplateRepository] sopra [GraphicTemplateRemoteClient].
@LazySingleton(as: GraphicTemplateRepository)
class GraphicTemplateRepositoryImpl implements GraphicTemplateRepository {
  final GraphicTemplateRemoteClient _remoteClient;

  GraphicTemplateRepositoryImpl({required GraphicTemplateRemoteClient remoteClient})
      : _remoteClient = remoteClient;

  @override
  Future<Result<List<GraphicTemplate>>> getTemplates() async {
    try {
      return Success(await _remoteClient.getTemplates());
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }
}
