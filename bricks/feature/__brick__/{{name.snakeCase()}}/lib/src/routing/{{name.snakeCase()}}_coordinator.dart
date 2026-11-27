/// Cross-feature destinations the {{name.snakeCase()}} feature needs. Implemented by the
/// app shell (`App{{name.pascalCase()}}Coordinator`) so the feature never imports other
/// features directly.
///
/// Add one destination getter per external screen, importing the project's
/// navigation package for `GraphNode`:
///
///   GraphNode getHomeDestination();
///
/// then implement it in `App{{name.pascalCase()}}Coordinator` and inject this
/// coordinator into the ViewModel (`getIt<{{name.pascalCase()}}Coordinator>()`).
abstract class {{name.pascalCase()}}Coordinator {
  // MASON: coordinator-destinations ({{name.snakeCase()}})
}
