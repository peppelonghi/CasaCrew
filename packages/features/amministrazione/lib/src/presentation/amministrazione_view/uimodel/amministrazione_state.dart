import 'package:casacrew_domain/casacrew_domain.dart';

class AmministrazioneData {
  const AmministrazioneData({
    this.organizations = const [],
    this.selectedOrganizationId,
    this.email = '',
    this.isLoadingOrganizations = false,
    this.isSubmitting = false,
    this.isEmailInvalid = false,
    this.loadError,
  });

  final List<Organization> organizations;
  final String? selectedOrganizationId;
  final String email;
  final bool isLoadingOrganizations;
  final bool isSubmitting;
  final bool isEmailInvalid;
  final String? loadError;

  AmministrazioneData copyWith({
    List<Organization>? organizations,
    String? selectedOrganizationId,
    String? email,
    bool? isLoadingOrganizations,
    bool? isSubmitting,
    bool? isEmailInvalid,
    String? loadError,
    bool clearLoadError = false,
  }) => AmministrazioneData(
    organizations: organizations ?? this.organizations,
    selectedOrganizationId:
        selectedOrganizationId ?? this.selectedOrganizationId,
    email: email ?? this.email,
    isLoadingOrganizations:
        isLoadingOrganizations ?? this.isLoadingOrganizations,
    isSubmitting: isSubmitting ?? this.isSubmitting,
    isEmailInvalid: isEmailInvalid ?? this.isEmailInvalid,
    loadError: clearLoadError ? null : (loadError ?? this.loadError),
  );
}
