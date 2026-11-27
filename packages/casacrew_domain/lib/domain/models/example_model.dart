import 'package:equatable/equatable.dart';

/// Example domain model.
///
/// This is a placeholder showing the shape of a domain entity. Delete it and
/// add your real models (immutable, Equatable) next to it.
class ExampleModel extends Equatable {
  final String id;
  final String name;

  const ExampleModel({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}
