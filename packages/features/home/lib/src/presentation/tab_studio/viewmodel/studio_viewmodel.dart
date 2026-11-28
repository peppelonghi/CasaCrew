import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../event/studio_event.dart';
import '../uimodel/studio_state.dart';
import '../uimodel/graphic_template_style.dart';

class StudioViewModel extends BaseViewModel<UiState<StudioData>, StudioIntent> {
  final ListingImportRepository _importRepository;
  final GraphicTemplateRepository _templateRepository;

  StudioViewModel(
    ConnectivityService connectivityService,
    this._importRepository,
    this._templateRepository,
  ) : super(
        const UiState<StudioData>(isLoading: false, data: StudioData()),
        connectivityService,
      ) {
    dispatch(const InitStudio());
  }

  @override
  void registerIntents() {
    onIntent<InitStudio>(_onInit);
    onIntent<StudioListingUrlChanged>(_onListingUrlChanged);
    onIntent<StudioSyncChanged>(_onSyncChanged);
    onIntent<StudioSectionChanged>(_onSectionChanged);
    onIntent<StudioDemoDataRequested>(_onDemoDataRequested);
    onIntent<StudioImportRequested>(_onImportRequested);
    onIntent<StudioOpenListingRequested>(_onOpenListingRequested);
    onIntent<StudioCoverPhotoSelected>(_onCoverPhotoSelected);
    onIntent<StudioRefreshCoverPhotoRequested>(_onRefreshCoverPhotoRequested);
    onIntent<StudioFieldChanged>(_onFieldChanged);
    onIntent<StudioTemplateSelected>(_onTemplateSelected);
    onIntent<StudioPostOptionsChanged>(_onPostOptionsChanged);
    onIntent<StudioSignatureChanged>(_onSignatureChanged);
    onIntent<StudioDemoSignatureRequested>(_onDemoSignatureRequested);
    onIntent<StudioPortraitRemoved>(_onPortraitRemoved);
    onIntent<StudioLogoRemoved>(_onLogoRemoved);
    onIntent<StudioPortraitPositionReset>(_onPortraitPositionReset);
    onIntent<StudioPrepareSocialPostRequested>(_onPrepareSocialPostRequested);
  }

  Future<void> _onInit(
    InitStudio event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final result = await _templateRepository.getTemplates();
    final current = state.data ?? const StudioData();
    switch (result) {
      case Success(:final data):
        // Tiene la scelta se esiste ancora, altrimenti il primo disegnabile.
        final selected = data.any((t) => t.id == current.templateId)
            ? current.templateId
            : data.where(isTemplateRenderable).firstOrNull?.id ?? '';
        emit(state.copyWith(
          data: current.copyWith(templates: data, templatesFailed: false, templateId: selected),
        ));
      case Failure():
        emit(state.copyWith(data: current.copyWith(templatesFailed: true)));
    }
  }

  Future<void> _onListingUrlChanged(
    StudioListingUrlChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(listingUrl: event.url)));
  }

  Future<void> _onSyncChanged(
    StudioSyncChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(syncWithTeam: event.enabled)));
  }

  Future<void> _onSectionChanged(
    StudioSectionChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(selectedSection: event.section)));
  }

  Future<void> _onTemplateSelected(
    StudioTemplateSelected event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(templateId: event.templateId)));
  }

  Future<void> _onPostOptionsChanged(
    StudioPostOptionsChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          postKind: event.postKind,
          openHouseDate: event.openHouseDate,
          openHouseStart: event.openHouseStart,
          openHouseEnd: event.openHouseEnd,
          soldInDays: event.soldInDays,
          graphicFormat: event.graphicFormat,
          cropX: event.cropX,
          cropY: event.cropY,
          showPrice: event.showPrice,
          showFacts: event.showFacts,
        ),
      ),
    );
  }

  Future<void> _onSignatureChanged(
    StudioSignatureChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          brandName: event.brandName,
          brandRole: event.brandRole,
          brandContact: event.brandContact,
          portraitUrl: event.portraitUrl,
          portraitScale: event.portraitScale,
          portraitX: event.portraitX,
          portraitY: event.portraitY,
          logoUrl: event.logoUrl,
          logoOnDark: event.logoOnDark,
        ),
      ),
    );
  }

  Future<void> _onDemoSignatureRequested(
    StudioDemoSignatureRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWithDemoSignature()));
  }

  Future<void> _onPortraitRemoved(
    StudioPortraitRemoved event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(clearPortrait: true)));
  }

  Future<void> _onLogoRemoved(
    StudioLogoRemoved event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(clearLogo: true)));
  }

  Future<void> _onPortraitPositionReset(
    StudioPortraitPositionReset event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    const defaults = StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          portraitScale: defaults.portraitScale,
          portraitX: defaults.portraitX,
          portraitY: defaults.portraitY,
        ),
      ),
    );
  }

  Future<void> _onPrepareSocialPostRequested(
    StudioPrepareSocialPostRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emitEvent(
      ShowSocialPostComposerEffect(
        initialCaption: _buildSocialCaption(current),
      ),
    );
  }

  static String _buildSocialCaption(StudioData data) {
    final post = PostSettings(
      kind: data.postKind,
      date: data.openHouseDate,
      start: data.openHouseStart,
      end: data.openHouseEnd,
      soldInDays: int.tryParse(data.soldInDays.trim()),
    );
    final location = [
      if (data.title.trim().isNotEmpty) data.title.trim(),
      if (data.city.trim().isNotEmpty) data.city.trim(),
    ].join(' · ');
    final price = formatPrice(
      ListingData(
        price: double.tryParse(data.price.replaceAll(',', '.')),
        pricePeriod: data.pricePeriod,
      ),
    );
    final facts = listingFacts(
      ListingData(
        sqm: double.tryParse(data.sqm.replaceAll(',', '.')),
        rooms: int.tryParse(data.rooms),
        bathrooms: int.tryParse(data.baths),
      ),
      sqmUnit: 'mq',
    ).join(' · ');

    return [
      post.heading,
      if (location.isNotEmpty) location,
      if (price.isNotEmpty) price,
      if (facts.isNotEmpty) facts,
    ].join('\n');
  }

  Future<void> _onDemoDataRequested(
    StudioDemoDataRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWithDemoData()));
  }

  Future<void> _onImportRequested(
    StudioImportRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    if (!current.canImport) return;

    final requestId = current.importRequestId + 1;
    emit(state.copyWith(data: current.copyWith(importRequestId: requestId)));
    logDiagnostic('StudioImportRequested url=${current.listingUrl.trim()}');

    await networkAction(
      emit,
      action: () => _importRepository.importFromUrl(current.listingUrl.trim()),
      onSuccess: (listing) {
        final latest = state.data ?? const StudioData();
        if (requestId != latest.importRequestId) return;
        emit(
          state.copyWith(
            data: latest.copyWith(
              title: listing.title,
              contract: _parseContract(listing.contract),
              city: listing.city,
              area: listing.area,
              sqm: listing.sqm,
              rooms: listing.rooms,
              baths: listing.baths,
              price: listing.price,
              pricePeriod: _parsePricePeriod(listing.pricePeriod),
              energyClass: listing.energyClass,
              referenceCode: listing.referenceCode,
              coverImageUrl: listing.coverImageUrl,
              importedSourceUrl: listing.sourceUrl,
              importedAt: listing.importedAt,
              importWarnings: listing.warnings,
            ),
          ),
        );
      },
      onFailure: (error) {
        final latest = state.data ?? const StudioData();
        if (requestId != latest.importRequestId) return;
        logDiagnostic('StudioImportRequested failure: ${error.message}');
        emitEvent(
          MessageEvent(
            ShowSnackBar(
              message: TextUiModel.fromValue(error.message),
              style: SnackBarStyle.error,
            ),
          ),
        );
      },
    );
  }

  Future<void> _onOpenListingRequested(
    StudioOpenListingRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final url = state.data?.importedSourceUrl?.trim();
    if (url == null || url.isEmpty) return;
    emitEvent(NavigationEffect.external(url));
  }

  Future<void> _onCoverPhotoSelected(
    StudioCoverPhotoSelected event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(state.copyWith(data: current.copyWith(coverImageUrl: event.path)));
  }

  Future<void> _onRefreshCoverPhotoRequested(
    StudioRefreshCoverPhotoRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    final sourceUrl = current.importedSourceUrl?.trim();
    if (sourceUrl == null || sourceUrl.isEmpty) return;

    final requestId = current.importRequestId + 1;
    emit(state.copyWith(data: current.copyWith(importRequestId: requestId)));

    await networkAction(
      emit,
      action: () => _importRepository.importFromUrl(sourceUrl),
      onSuccess: (listing) {
        final latest = state.data ?? const StudioData();
        if (requestId != latest.importRequestId) return;
        emit(
          state.copyWith(
            data: latest.copyWith(
              coverImageUrl: listing.coverImageUrl,
              importedAt: listing.importedAt,
            ),
          ),
        );
      },
      onFailure: (error) {
        final latest = state.data ?? const StudioData();
        if (requestId != latest.importRequestId) return;
        emitEvent(
          MessageEvent(
            ShowSnackBar(
              message: TextUiModel.fromValue(error.message),
              style: SnackBarStyle.error,
            ),
          ),
        );
      },
    );
  }

  Future<void> _onFieldChanged(
    StudioFieldChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          title: event.title,
          contract: event.contract,
          city: event.city,
          area: event.area,
          sqm: event.sqm,
          rooms: event.rooms,
          baths: event.baths,
          price: event.price,
          pricePeriod: event.pricePeriod,
          energyClass: event.energyClass,
          referenceCode: event.referenceCode,
        ),
      ),
    );
  }

  static const Map<String, ListingContract> _contractByRaw = {
    'vendita': ListingContract.vendita,
    'affitto': ListingContract.affitto,
  };

  static const Map<String, PricePeriod> _pricePeriodByRaw = {
    '': PricePeriod.nessuno,
    'non indicato': PricePeriod.nessuno,
    'al mese': PricePeriod.mese,
    '/mese': PricePeriod.mese,
    'mese': PricePeriod.mese,
    'a settimana': PricePeriod.settimana,
    '/settimana': PricePeriod.settimana,
    'settimana': PricePeriod.settimana,
    'al giorno': PricePeriod.giorno,
    '/giorno': PricePeriod.giorno,
    'giorno': PricePeriod.giorno,
  };

  static ListingContract _parseContract(String raw) =>
      _contractByRaw[raw.trim().toLowerCase()] ?? ListingContract.vendita;

  static PricePeriod _parsePricePeriod(String raw) =>
      _pricePeriodByRaw[raw.trim().toLowerCase()] ?? PricePeriod.nessuno;
}
