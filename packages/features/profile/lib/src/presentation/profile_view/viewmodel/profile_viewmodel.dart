import 'dart:async';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_profile/l10n/profile_localizations.dart';

import '../event/profile_event.dart';
import '../uimodel/profile_state.dart';

class ProfileViewModel
    extends BaseViewModel<UiState<ProfileData>, ProfileIntent> {
  final ProfileRepository _profileRepository;
  final SignatureRepository _signatureRepository;

  StreamSubscription<Result<Profile?>>? _profileSub;
  StreamSubscription<Result<DraftSignature?>>? _studioSigSub;
  StreamSubscription<Result<DraftSignature?>>? _socialSigSub;

  ProfileViewModel(
    ConnectivityService connectivityService,
    this._profileRepository,
    this._signatureRepository,
  ) : super(
        const UiState<ProfileData>(isLoading: false, data: ProfileData()),
        connectivityService,
      ) {
    dispatch(const InitProfile());
  }

  ProfileData get _data => state.data ?? const ProfileData();

  @override
  void registerIntents() {
    onIntent<InitProfile>(_onInit);
    onIntent<ProfileSynced>(_onProfileSynced);
    onIntent<ProfileStudioSignatureSynced>(_onStudioSignatureSynced);
    onIntent<ProfileSocialSignatureSynced>(_onSocialSignatureSynced);
    onIntent<ProfileFieldChanged>(
      (e, emit) => emit(
        state.copyWith(
          data: _data.copyWith(
            fullName: e.fullName,
            roleTitle: e.roleTitle,
            phone: e.phone,
            contactLine: e.contactLine,
            hasUnsavedProfileChanges: true,
          ),
        ),
      ),
    );
    onIntent<ProfileSignatureTabChanged>(
      (e, emit) => emit(
        state.copyWith(data: _data.copyWith(selectedSignatureTab: e.tab)),
      ),
    );
    onIntent<ProfileStudioSignatureChanged>(
      (e, emit) => emit(
        state.copyWith(
          data: _data.copyWith(
            studioName: e.name,
            studioRole: e.role,
            studioContact: e.contact,
            hasUnsavedSignatureChanges: true,
          ),
        ),
      ),
    );
    onIntent<ProfileSocialSignatureChanged>(
      (e, emit) => emit(
        state.copyWith(
          data: _data.copyWith(
            socialText: e.text,
            hasUnsavedSignatureChanges: true,
          ),
        ),
      ),
    );
    onIntent<ProfileSignatureMediaChanged>(
      (e, emit) => emit(
        state.copyWith(
          data: _data.copyWith(
            portraitUrl: e.portraitUrl,
            clearPortrait: e.clearPortrait,
            logoUrl: e.logoUrl,
            clearLogo: e.clearLogo,
            logoDarkUrl: e.logoDarkUrl,
            clearLogoDark: e.clearLogoDark,
            logoOnDark: e.logoOnDark,
            hasUnsavedSignatureChanges: true,
          ),
        ),
      ),
    );
    onIntent<ProfileSavePersonalRequested>(_onSavePersonalRequested);
    onIntent<ProfileSaveSignaturesRequested>(_onSaveSignaturesRequested);
    onIntent<ProfileBackRequested>(
      (_, _) async => emitEvent(NavigationEffect.pop()),
    );
  }

  Future<void> _onInit(
    InitProfile event,
    Emitter<UiState<ProfileData>> emit,
  ) async {
    _profileSub ??= _profileRepository.watch().listen((result) {
      if (result case Success(:final data)) {
        dispatch(ProfileSynced(data));
      }
    });
    _studioSigSub ??= _signatureRepository
        .watch(DraftKind.property)
        .listen((result) {
          if (result case Success(:final data)) {
            dispatch(ProfileStudioSignatureSynced(data));
          }
        });
    _socialSigSub ??= _signatureRepository
        .watch(DraftKind.topic)
        .listen((result) {
          if (result case Success(:final data)) {
            dispatch(ProfileSocialSignatureSynced(data));
          }
        });
  }

  Future<void> _onProfileSynced(
    ProfileSynced event,
    Emitter<UiState<ProfileData>> emit,
  ) async {
    final p = event.profile;
    if (p == null || _data.hasUnsavedProfileChanges) return;
    emit(
      state.copyWith(
        data: _data.copyWith(
          userId: p.userId,
          fullName: p.fullName ?? '',
          roleTitle: p.roleTitle ?? '',
          phone: p.phone ?? '',
          contactLine: p.contactLine ?? '',
          defaultOrganizationId: p.defaultOrganizationId,
          organizationName: p.organizationName ?? '',
        ),
      ),
    );
  }

  Future<void> _onStudioSignatureSynced(
    ProfileStudioSignatureSynced event,
    Emitter<UiState<ProfileData>> emit,
  ) async {
    final s = event.signature;
    if (s == null || _data.hasUnsavedSignatureChanges) return;
    emit(
      state.copyWith(
        data: _data.copyWith(
          studioName: s.name ?? '',
          studioRole: s.role ?? '',
          studioContact: s.contact ?? '',
          portraitUrl: s.portraitUrl ?? _data.portraitUrl,
          logoUrl: s.logoUrl ?? _data.logoUrl,
          logoDarkUrl: s.logoDarkUrl ?? _data.logoDarkUrl,
          logoOnDark: s.logoOnDark ?? _data.logoOnDark,
        ),
      ),
    );
  }

  Future<void> _onSocialSignatureSynced(
    ProfileSocialSignatureSynced event,
    Emitter<UiState<ProfileData>> emit,
  ) async {
    final s = event.signature;
    if (s == null || _data.hasUnsavedSignatureChanges) return;
    emit(
      state.copyWith(
        data: _data.copyWith(
          socialText: s.text ?? '',
          portraitUrl: _data.portraitUrl ?? s.portraitUrl,
          logoUrl: _data.logoUrl ?? s.logoUrl,
          logoDarkUrl: _data.logoDarkUrl ?? s.logoDarkUrl,
          logoOnDark: _data.logoOnDark || (s.logoOnDark ?? false),
        ),
      ),
    );
  }

  Future<void> _onSavePersonalRequested(
    ProfileSavePersonalRequested event,
    Emitter<UiState<ProfileData>> emit,
  ) async {
    final d = _data;
    if (!d.canSaveProfile) return;
    emit(state.copyWith(data: d.copyWith(isSavingProfile: true)));
    try {
      final profile = Profile(
        userId: d.userId,
        fullName: d.fullName.trim(),
        roleTitle: d.roleTitle.trim().isEmpty ? null : d.roleTitle.trim(),
        phone: d.phone.trim().isEmpty ? null : d.phone.trim(),
        contactLine:
            d.contactLine.trim().isEmpty ? null : d.contactLine.trim(),
        defaultOrganizationId: d.defaultOrganizationId,
        organizationName: d.organizationName.isEmpty ? null : d.organizationName,
      );
      final res = await _profileRepository.save(profile);
      if (res is Failure<void>) {
        _snackBar((l10n) => l10n.profileSaveError, SnackBarStyle.error);
      } else {
        emit(
          state.copyWith(
            data: _data.copyWith(hasUnsavedProfileChanges: false),
          ),
        );
        _snackBar(
          (l10n) => l10n.profileSavePersonalSuccess,
          SnackBarStyle.success,
        );
      }
    } finally {
      emit(state.copyWith(data: _data.copyWith(isSavingProfile: false)));
    }
  }

  Future<void> _onSaveSignaturesRequested(
    ProfileSaveSignaturesRequested event,
    Emitter<UiState<ProfileData>> emit,
  ) async {
    final d = _data;
    if (!d.canSaveSignatures) return;
    emit(state.copyWith(data: d.copyWith(isSavingSignatures: true)));
    try {
      final studioSig = DraftSignature(
        name: d.studioName.trim(),
        role: d.studioRole.trim(),
        contact: d.studioContact.trim(),
        portraitUrl: d.portraitUrl,
        logoUrl: d.logoUrl,
        logoDarkUrl: d.logoDarkUrl,
        logoOnDark: d.logoOnDark,
      );
      final socialSig = DraftSignature(
        text: d.socialText.trim(),
        portraitUrl: d.portraitUrl,
        logoUrl: d.logoUrl,
        logoDarkUrl: d.logoDarkUrl,
        logoOnDark: d.logoOnDark,
      );

      final (studioRes, socialRes) = await (
        _signatureRepository.save(DraftKind.property, studioSig),
        _signatureRepository.save(DraftKind.topic, socialSig),
      ).wait;

      if (studioRes is Failure<void> || socialRes is Failure<void>) {
        _snackBar((l10n) => l10n.profileSaveError, SnackBarStyle.error);
      } else {
        emit(
          state.copyWith(
            data: _data.copyWith(hasUnsavedSignatureChanges: false),
          ),
        );
        _snackBar(
          (l10n) => l10n.profileSaveSignaturesSuccess,
          SnackBarStyle.success,
        );
      }
    } finally {
      emit(state.copyWith(data: _data.copyWith(isSavingSignatures: false)));
    }
  }

  void _snackBar(
    String Function(ProfileLocalizations) message,
    SnackBarStyle style,
  ) {
    emitEvent(
      MessageEvent(
        ShowSnackBar(
          message: ResourceTextUiModel<ProfileLocalizations>(message),
          style: style,
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _profileSub?.cancel();
    await _studioSigSub?.cancel();
    await _socialSigSub?.cancel();
    return super.close();
  }
}
