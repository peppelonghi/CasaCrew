import 'package:injectable/injectable.dart';
import 'package:{{project_name.snakeCase()}}_domain/{{project_name.snakeCase()}}_domain.dart';
import 'package:{{project_name.snakeCase()}}_common/{{project_name.snakeCase()}}_common.dart';
{{#hasLocalDatasource}}
import '../datasource/{{name.snakeCase()}}/{{name.snakeCase()}}_local_datasource.dart';
{{/hasLocalDatasource}}
{{#hasRemoteDatasource}}
import '../datasource/{{name.snakeCase()}}/{{name.snakeCase()}}_remote_client.dart';
{{/hasRemoteDatasource}}
{{#hasCacheDatasource}}
import '../datasource/{{name.snakeCase()}}/{{name.snakeCase()}}_cache_datasource.dart';
{{/hasCacheDatasource}}

/// Implementation of {{name.pascalCase()}}Repository.
///
/// Coordinates data sources:
{{#hasLocalDatasource}}
/// - {{name.pascalCase()}}LocalDataSource (local database)
{{/hasLocalDatasource}}
{{#hasRemoteDatasource}}
/// - {{name.pascalCase()}}RemoteClient (remote API)
{{/hasRemoteDatasource}}
{{#hasCacheDatasource}}
/// - {{name.pascalCase()}}CacheDataSource (in-memory cache)
{{/hasCacheDatasource}}
///
/// Exposes domain models via Result<T> for functional error handling.
/// Registrato nel DI da injectable: rilancia build_runner dopo le modifiche.
@LazySingleton(as: {{name.pascalCase()}}Repository)
class {{name.pascalCase()}}RepositoryImpl implements {{name.pascalCase()}}Repository {
{{#hasLocalDatasource}}
  final {{name.pascalCase()}}LocalDataSource _localDataSource;
{{/hasLocalDatasource}}
{{#hasRemoteDatasource}}
  final {{name.pascalCase()}}RemoteClient _remoteClient;
{{/hasRemoteDatasource}}
{{#hasCacheDatasource}}
  final {{name.pascalCase()}}CacheDataSource _cacheDataSource;
{{/hasCacheDatasource}}

{{#hasDatasource}}
  {{name.pascalCase()}}RepositoryImpl({
{{#hasLocalDatasource}}
    required {{name.pascalCase()}}LocalDataSource localDataSource,
{{/hasLocalDatasource}}
{{#hasRemoteDatasource}}
    required {{name.pascalCase()}}RemoteClient remoteClient,
{{/hasRemoteDatasource}}
{{#hasCacheDatasource}}
    required {{name.pascalCase()}}CacheDataSource cacheDataSource,
{{/hasCacheDatasource}}
  }) : {{#hasLocalDatasource}}_localDataSource = localDataSource{{/hasLocalDatasource}}{{#hasRemoteDatasource}}{{#hasLocalDatasource}},
       {{/hasLocalDatasource}}_remoteClient = remoteClient{{/hasRemoteDatasource}}{{#hasCacheDatasource}}{{#hasLocalOrRemote}},
       {{/hasLocalOrRemote}}_cacheDataSource = cacheDataSource{{/hasCacheDatasource}};
{{/hasDatasource}}
{{^hasDatasource}}
  {{name.pascalCase()}}RepositoryImpl();
{{/hasDatasource}}

  // TODO: Implement your repository methods here.
  // Use Result<T>.success() / Result<T>.failure() for functional error handling.
  // Use mapper extensions to convert DTO/Entity → domain models.
{{#useReactivePattern}}
  // Example pattern (Stream):
  //
  // Stream<Result<{{domainModelName}}>> getById(String id) {
  //   return _localDataSource.watchById(id)
  //     .map((entity) => Result.success(entity.toDomain()))
  //     .onErrorReturn((e) => Result.failure(GenericError(e.toString())));
  // }
{{/useReactivePattern}}
{{^useReactivePattern}}
  // Example pattern (Future):
  //
  // Future<Result<{{domainModelName}}>> getById(String id) async {
  //   try {
  //     final dto = await _remoteClient.getById(id);
  //     return Result.success(dto.toDomain());
  //   } catch (e) {
  //     return Result.failure(GenericError(e.toString()));
  //   }
  // }
{{/useReactivePattern}}
}
