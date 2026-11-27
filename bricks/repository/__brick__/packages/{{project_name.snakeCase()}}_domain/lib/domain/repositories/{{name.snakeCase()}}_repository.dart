import 'package:{{project_name.snakeCase()}}_common/{{project_name.snakeCase()}}_common.dart';

/// Repository interface for {{domainModelName}} domain operations.
///
/// Coordinates {{#hasLocalDatasource}}local{{/hasLocalDatasource}}{{#hasRemoteDatasource}}{{#hasLocalDatasource}}/{{/hasLocalDatasource}}remote{{/hasRemoteDatasource}}{{#hasCacheDatasource}}{{#hasRemoteDatasource}}/{{/hasRemoteDatasource}}cache{{/hasCacheDatasource}} data sources.
{{#useReactivePattern}}
/// Uses reactive stream pattern (local-first with sync).
{{/useReactivePattern}}
{{^useReactivePattern}}
/// Uses simple future-based pattern.
{{/useReactivePattern}}
abstract class {{name.pascalCase()}}Repository {
  // TODO: Define your repository methods here using Result<T> for error handling.
  // Example:
{{#useReactivePattern}}
  // Stream<Result<List<{{domainModelName}}>>> getAll();
  // Stream<Result<{{domainModelName}}>> getById(String id);
  // Future<Result<void>> create({{domainModelName}} item);
  // Future<Result<void>> update({{domainModelName}} item);
  // Future<Result<void>> delete(String id);
{{/useReactivePattern}}
{{^useReactivePattern}}
  // Future<Result<List<{{domainModelName}}>>> getAll();
  // Future<Result<{{domainModelName}}>> getById(String id);
  // Future<Result<void>> create({{domainModelName}} item);
  // Future<Result<void>> update({{domainModelName}} item);
  // Future<Result<void>> delete(String id);
{{/useReactivePattern}}
}
