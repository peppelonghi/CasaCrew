import 'package:equatable/equatable.dart';

/// Profilo dell'utente corrente e relativa organizzazione di default.
class Profile extends Equatable {
  const Profile({
    required this.userId,
    this.fullName,
    this.roleTitle,
    this.phone,
    this.contactLine,
    this.defaultOrganizationId,
    this.organizationName,
    this.organizationSlug,
    this.organizationAccentColor,
  });

  final String userId;
  final String? fullName;
  final String? roleTitle;
  final String? phone;
  final String? contactLine;
  final String? defaultOrganizationId;
  final String? organizationName;
  final String? organizationSlug;
  final String? organizationAccentColor;

  String get displayName => (fullName ?? '').trim();

  String get initials {
    final parts = displayName
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '';
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toLowerCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toLowerCase();
  }

  Profile copyWith({
    String? userId,
    String? fullName,
    String? roleTitle,
    String? phone,
    String? contactLine,
    String? defaultOrganizationId,
    String? organizationName,
    String? organizationSlug,
    String? organizationAccentColor,
  }) => Profile(
    userId: userId ?? this.userId,
    fullName: fullName ?? this.fullName,
    roleTitle: roleTitle ?? this.roleTitle,
    phone: phone ?? this.phone,
    contactLine: contactLine ?? this.contactLine,
    defaultOrganizationId:
        defaultOrganizationId ?? this.defaultOrganizationId,
    organizationName: organizationName ?? this.organizationName,
    organizationSlug: organizationSlug ?? this.organizationSlug,
    organizationAccentColor:
        organizationAccentColor ?? this.organizationAccentColor,
  );

  @override
  List<Object?> get props => [
    userId,
    fullName,
    roleTitle,
    phone,
    contactLine,
    defaultOrganizationId,
    organizationName,
    organizationSlug,
    organizationAccentColor,
  ];
}
