import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import '../event/studio_event.dart';
import '../uimodel/studio_state.dart';
import '../viewmodel/studio_viewmodel.dart';

class StudioScreen
    extends BaseScreen<StudioViewModel, UiState<StudioData>, StudioIntent> {
  StudioScreen({
    super.key,
    required StudioViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         backgroundBuilder: (_, child) => child,
         compactBuilder: (_, state, vm, _) =>
             _buildBody(state, vm, isWide: false),
         mediumBuilder: (_, state, vm, _) =>
             _buildBody(state, vm, isWide: false),
         expandedBuilder: (_, state, vm, _) =>
             _buildBody(state, vm, isWide: true),
       );

  static Widget _buildBody(
    UiState<StudioData> state,
    StudioViewModel vm, {
    required bool isWide,
  }) {
    final data = state.data;
    if (data == null) return const SizedBox.shrink();
    return _StudioContent(
      data: data,
      isLoading: state.isLoading,
      onIntent: vm.dispatch,
      isWide: isWide,
    );
  }
}

class _StudioContent extends StatefulWidget {
  const _StudioContent({
    required this.data,
    required this.isLoading,
    required this.onIntent,
    required this.isWide,
  });

  final StudioData data;
  final bool isLoading;
  final void Function(StudioIntent intent) onIntent;
  final bool isWide;

  @override
  State<_StudioContent> createState() => _StudioContentState();
}

class _StudioContentState extends State<_StudioContent> {
  late final TextEditingController _urlController = TextEditingController(
    text: widget.data.listingUrl,
  );
  late final TextEditingController _titleController = TextEditingController(
    text: widget.data.title,
  );
  late final TextEditingController _cityController = TextEditingController(
    text: widget.data.city,
  );
  late final TextEditingController _areaController = TextEditingController(
    text: widget.data.area,
  );
  late final TextEditingController _sqmController = TextEditingController(
    text: widget.data.sqm,
  );
  late final TextEditingController _roomsController = TextEditingController(
    text: widget.data.rooms,
  );
  late final TextEditingController _bathsController = TextEditingController(
    text: widget.data.baths,
  );
  late final TextEditingController _priceController = TextEditingController(
    text: widget.data.price,
  );
  late final TextEditingController _energyController = TextEditingController(
    text: widget.data.energyClass,
  );
  late final TextEditingController _refController = TextEditingController(
    text: widget.data.referenceCode,
  );

  @override
  void didUpdateWidget(covariant _StudioContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncController(_titleController, widget.data.title);
    _syncController(_cityController, widget.data.city);
    _syncController(_areaController, widget.data.area);
    _syncController(_sqmController, widget.data.sqm);
    _syncController(_roomsController, widget.data.rooms);
    _syncController(_bathsController, widget.data.baths);
    _syncController(_priceController, widget.data.price);
    _syncController(_energyController, widget.data.energyClass);
    _syncController(_refController, widget.data.referenceCode);
  }

  void _syncController(TextEditingController controller, String value) {
    if (controller.text != value) {
      controller.text = value;
    }
  }

  @override
  void dispose() {
    _urlController.dispose();
    _titleController.dispose();
    _cityController.dispose();
    _areaController.dispose();
    _sqmController.dispose();
    _roomsController.dispose();
    _bathsController.dispose();
    _priceController.dispose();
    _energyController.dispose();
    _refController.dispose();
    super.dispose();
  }

  String _localizeWarning(HomeLocalizations l10n, String code) => switch (code) {
    'missing_title' => l10n.studioWarnMissingTitle,
    'missing_city' => l10n.studioWarnMissingCity,
    'missing_price' => l10n.studioWarnMissingPrice,
    'missing_sqm' => l10n.studioWarnMissingSqm,
    'missing_cover_image' => l10n.studioWarnMissingCover,
    _ => code,
  };

  Widget _buildHeader(HomeLocalizations l10n) => CrewHomeHeader(
    eyebrow: l10n.studioEyebrow,
    title: l10n.studioHeading,
    subtitle: l10n.studioSubtitle,
    statusChip: CrewStatusChip(
      label: l10n.studioDraftOnline,
      tone: CrewStatusTone.success,
    ),
    trailing: const CrewStatusChip(
      label: 'Platinum',
      tone: CrewStatusTone.neutral,
      showDot: false,
    ),
  );

  Widget _buildImportCard(HomeLocalizations l10n) => CrewGlass(
    borderRadius: CasacrewRadius.brPanel,
    padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: CrewText.titleMedium(l10n.studioImportTitle)),
            CrewStatusChip(
              label: l10n.studioImportBadge,
              tone: CrewStatusTone.info,
              showDot: false,
            ),
          ],
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewTextField(
          label: l10n.studioImportUrlLabel,
          controller: _urlController,
          hintText: l10n.studioImportUrlHint,
          keyboardType: TextInputType.url,
          onChanged: (v) => widget.onIntent(StudioListingUrlChanged(v)),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewButton(
          label: l10n.studioImportAction,
          style: CrewButtonStyle.primary,
          expand: true,
          loading: widget.isLoading,
          enabled: widget.data.canImport && !widget.isLoading,
          onPressed: widget.data.canImport
              ? () => widget.onIntent(const StudioImportRequested())
              : null,
        ),
        if (widget.data.importedAt != null) ...[
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewText.bodySmall(
            widget.data.importWarnings.isNotEmpty
                ? widget.data.importWarnings
                      .map((code) => _localizeWarning(l10n, code))
                      .join(' ')
                : l10n.studioDraftOnline,
          ),
        ],
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: CrewText.bodySmall(l10n.studioImportOr)),
            CrewButton(
              label: l10n.studioTryDemoCarla,
              style: CrewButtonStyle.text,
              onPressed: () =>
                  widget.onIntent(const StudioDemoDataRequested()),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _buildSyncCard(HomeLocalizations l10n) => CrewGlass(
    borderRadius: CasacrewRadius.brPanel,
    padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(child: CrewText.bodyMedium(l10n.studioSyncTitle)),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
            Switch.adaptive(
              value: widget.data.syncWithTeam,
              onChanged: (v) => widget.onIntent(StudioSyncChanged(v)),
            ),
          ],
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
        CrewText.bodySmall(l10n.studioSyncHelper),
      ],
    ),
  );

  Widget _buildSegmented(HomeLocalizations l10n) =>
      CrewSegmentedControl<StudioSection>(
        selected: widget.data.selectedSection,
        onChanged: (section) =>
            widget.onIntent(StudioSectionChanged(section)),
        options: [
          CrewOptionItem(
            value: StudioSection.property,
            label: l10n.studioSegProperty,
          ),
          CrewOptionItem(
            value: StudioSection.template,
            label: l10n.studioSegTemplate,
          ),
          CrewOptionItem(
            value: StudioSection.signature,
            label: l10n.studioSegSignature,
          ),
        ],
      );

  Widget _buildPropertyFormCard(HomeLocalizations l10n) => CrewGlass(
    borderRadius: CasacrewRadius.brPanel,
    padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CrewGlass(
          borderRadius: CasacrewRadius.brField,
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: Row(
            children: [
              const Icon(Icons.image_outlined),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CrewText.titleSmall(l10n.studioUploadTitle),
                    CrewText.bodySmall(l10n.studioUploadHint),
                  ],
                ),
              ),
              const Icon(Icons.upload_outlined),
            ],
          ),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        Row(
          children: [
            Expanded(
              child: CrewTextField(
                label: l10n.studioTitleLabel,
                controller: _titleController,
                hintText: l10n.studioTitleHint,
                onChanged: (v) =>
                    widget.onIntent(StudioFieldChanged(title: v)),
              ),
            ),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
            Expanded(
              child: CrewTextField(
                label: l10n.studioContractLabel,
                hintText: l10n.studioContractSale,
                readOnly: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewTextField(
          label: l10n.studioCityLabel,
          controller: _cityController,
          hintText: l10n.studioCityHint,
          onChanged: (v) => widget.onIntent(StudioFieldChanged(city: v)),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewTextField(
          label: l10n.studioAreaLabel,
          controller: _areaController,
          hintText: l10n.studioAreaHint,
          onChanged: (v) => widget.onIntent(StudioFieldChanged(area: v)),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        Row(
          children: [
            Expanded(
              child: CrewTextField(
                label: l10n.studioSqmLabel,
                controller: _sqmController,
                hintText: '70',
                keyboardType: TextInputType.number,
                onChanged: (v) => widget.onIntent(StudioFieldChanged(sqm: v)),
              ),
            ),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
            Expanded(
              child: CrewTextField(
                label: l10n.studioRoomsLabel,
                controller: _roomsController,
                hintText: '2',
                keyboardType: TextInputType.number,
                onChanged: (v) => widget.onIntent(StudioFieldChanged(rooms: v)),
              ),
            ),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
            Expanded(
              child: CrewTextField(
                label: l10n.studioBathsLabel,
                controller: _bathsController,
                hintText: '1',
                keyboardType: TextInputType.number,
                onChanged: (v) => widget.onIntent(StudioFieldChanged(baths: v)),
              ),
            ),
          ],
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        Row(
          children: [
            Expanded(
              child: CrewTextField(
                label: l10n.studioPriceLabel,
                controller: _priceController,
                hintText: '500',
                keyboardType: TextInputType.number,
                onChanged: (v) => widget.onIntent(StudioFieldChanged(price: v)),
              ),
            ),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
            Expanded(
              child: CrewTextField(
                label: l10n.studioPricePeriodLabel,
                hintText: l10n.studioPricePeriodNone,
                readOnly: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        Row(
          children: [
            Expanded(
              child: CrewTextField(
                label: l10n.studioEnergyLabel,
                controller: _energyController,
                hintText: 'Es. G',
                onChanged: (v) =>
                    widget.onIntent(StudioFieldChanged(energyClass: v)),
              ),
            ),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
            Expanded(
              child: CrewTextField(
                label: l10n.studioRefLabel,
                controller: _refController,
                hintText: l10n.studioRefHint,
                onChanged: (v) =>
                    widget.onIntent(StudioFieldChanged(referenceCode: v)),
              ),
            ),
          ],
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewText.bodySmall(l10n.studioEmptyFieldsNote),
      ],
    ),
  );

  Widget _buildSectionBody(HomeLocalizations l10n) {
    if (widget.data.selectedSection == StudioSection.property) {
      return _buildPropertyFormCard(l10n);
    }
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
      child: CrewText.bodyMedium(l10n.studioSectionComingSoon),
    );
  }

  Widget _buildPreviewCard(HomeLocalizations l10n) {
    final canDownload = widget.data.canDownload;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CrewText.labelSmall(l10n.studioPreviewEyebrow),
              CrewText.bodySmall(l10n.studioPreviewSize),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewGlass(
            borderRadius: CasacrewRadius.brField,
            padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.data.coverImageUrl != null)
                  ClipRRect(
                    borderRadius: CasacrewRadius.brField,
                    child: Image.network(
                      widget.data.coverImageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const Icon(
                        Icons.image_outlined,
                        size: CasacrewIconSize.xl,
                      ),
                    ),
                  )
                else
                  const Icon(Icons.image_outlined, size: CasacrewIconSize.xl),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                CrewText.titleMedium(
                  canDownload
                      ? widget.data.title
                      : l10n.studioPreviewEmptyTitle,
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                CrewText.bodySmall(
                  canDownload
                      ? '${widget.data.city}${widget.data.area.isNotEmpty ? ' · ${widget.data.area}' : ''}'
                      : l10n.studioPreviewEmptySubtitle,
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                CrewButton(
                  label: l10n.studioTryDemoAction,
                  style: CrewButtonStyle.secondary,
                  onPressed: () =>
                      widget.onIntent(const StudioDemoDataRequested()),
                ),
              ],
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          Row(
            children: [
              Expanded(
                child: CrewButton(
                  label: l10n.studioDownloadPng,
                  style: CrewButtonStyle.primary,
                  expand: true,
                  enabled: canDownload,
                  onPressed: canDownload ? () {} : null,
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              CrewButton(
                label: l10n.studioDownloadJpg,
                style: CrewButtonStyle.secondary,
                enabled: canDownload,
                onPressed: canDownload ? () {} : null,
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          Row(
            children: [
              Expanded(
                child: CrewButton(
                  label: l10n.studioPreparePost,
                  style: CrewButtonStyle.secondary,
                  expand: true,
                  enabled: canDownload,
                  onPressed: canDownload ? () {} : null,
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              Expanded(
                child: CrewButton(
                  label: l10n.studioSaveDraft,
                  style: CrewButtonStyle.secondary,
                  expand: true,
                  enabled: canDownload,
                  onPressed: canDownload ? () {} : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          Center(
            child: CrewButton(
              label: l10n.studioMyDraftsLink,
              style: CrewButtonStyle.text,
              onPressed: () {},
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodySmall(l10n.studioPreviewFooter),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          Center(
            child: CrewButton(
              label: l10n.studioCopyPostData,
              style: CrewButtonStyle.text,
              enabled: canDownload,
              onPressed: canDownload ? () {} : null,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final bottomInset = widget.isWide
        ? CasacrewSpacing.kCasacrewSpacingL
        : CasacrewSpacing.kCasacrewSpacingXXL * 2;

    if (widget.isWide) {
      return SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          bottomInset,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(l10n),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildImportCard(l10n),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                      _buildSyncCard(l10n),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                      _buildSegmented(l10n),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                      _buildSectionBody(l10n),
                    ],
                  ),
                ),
                const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                Expanded(
                  flex: 2,
                  child: _buildPreviewCard(l10n),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        CasacrewSpacing.kCasacrewSpacingM,
        CasacrewSpacing.kCasacrewSpacingM,
        CasacrewSpacing.kCasacrewSpacingM,
        bottomInset,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(l10n),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          _buildImportCard(l10n),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          _buildSyncCard(l10n),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          _buildSegmented(l10n),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          _buildSectionBody(l10n),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          _buildPreviewCard(l10n),
        ],
      ),
    );
  }
}
