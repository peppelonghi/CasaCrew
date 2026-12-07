import 'package:equatable/equatable.dart';

/// Modello di dominio Invitation: immutabile e confrontabile per valore.
class Invitation extends Equatable {
  const Invitation({
    required this.id,
    required this.organizationId,
    required this.email,
    required this.role,
    required this.expiresAt,
    required this.createdAt,
    this.acceptedAt,
  });

  final String id;
  final String organizationId;
  final String email;
  final String role;
  final DateTime expiresAt;
  final DateTime? acceptedAt;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
    id,
    organizationId,
    email,
    role,
    expiresAt,
    acceptedAt,
    createdAt,
  ];
}
