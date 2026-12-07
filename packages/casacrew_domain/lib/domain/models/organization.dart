import 'package:equatable/equatable.dart';

/// Modello di dominio Organization (agenzia immobiliare).
class Organization extends Equatable {
  const Organization({
    required this.id,
    required this.name,
    this.slug,
  });

  final String id;
  final String name;
  final String? slug;

  @override
  List<Object?> get props => [id, name, slug];
}
