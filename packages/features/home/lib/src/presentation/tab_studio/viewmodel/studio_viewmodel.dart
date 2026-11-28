import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import '../event/studio_event.dart';
import '../uimodel/studio_state.dart';

class StudioViewModel extends BaseViewModel<UiState<StudioData>, StudioIntent> {
  final ListingImportRepository _importRepository;

  StudioViewModel(
    ConnectivityService connectivityService,
    this._importRepository,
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
    onIntent<StudioFieldChanged>(_onFieldChanged);
  }

  Future<void> _onInit(
    InitStudio event,
    Emitter<UiState<StudioData>> emit,
  ) async {}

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

  Future<void> _onDemoDataRequested(
    StudioDemoDataRequested event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          title: 'Villa indipendente',
          city: 'Aci Castello',
          area: 'Scogliera',
          sqm: '180',
          rooms: '5',
          baths: '3',
          price: '420000',
          energyClass: 'A1',
          referenceCode: 'CC-CARLA',
        ),
      ),
    );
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
              contract: listing.contract,
              city: listing.city,
              area: listing.area,
              sqm: listing.sqm,
              rooms: listing.rooms,
              baths: listing.baths,
              price: listing.price,
              pricePeriod: listing.pricePeriod,
              energyClass: listing.energyClass,
              referenceCode: listing.referenceCode,
              coverImageUrl: listing.coverImageUrl,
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

  Future<void> _onFieldChanged(
    StudioFieldChanged event,
    Emitter<UiState<StudioData>> emit,
  ) async {
    final current = state.data ?? const StudioData();
    emit(
      state.copyWith(
        data: current.copyWith(
          title: event.title,
          city: event.city,
          area: event.area,
          sqm: event.sqm,
          rooms: event.rooms,
          baths: event.baths,
          price: event.price,
          energyClass: event.energyClass,
          referenceCode: event.referenceCode,
        ),
      ),
    );
  }
}
