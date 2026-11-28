import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/studio_event.dart';
import '../../uimodel/studio_state.dart';
import '../studio_image_picker.dart';

/// Tab 1 — Immobile: caricamento foto e campi principali dell'immobile.
class StudioPropertySection extends StatefulWidget {
  const StudioPropertySection({
    super.key,
    required this.data,
    required this.isLoading,
    required this.onIntent,
  });

  final StudioData data;
  final bool isLoading;
  final void Function(StudioIntent intent) onIntent;

  @override
  State<StudioPropertySection> createState() => _StudioPropertySectionState();
}

class _StudioPropertySectionState extends State<StudioPropertySection> {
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
  void didUpdateWidget(covariant StudioPropertySection oldWidget) {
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

  Future<void> _pickCoverPhoto() async {
    final ref = await pickStudioImageRef();
    if (ref == null || !mounted) return;
    widget.onIntent(StudioCoverPhotoSelected(ref));
  }

  String _pricePeriodLabel(HomeLocalizations l10n, PricePeriod period) =>
      switch (period) {
        PricePeriod.nessuno => l10n.studioPricePeriodNone,
        PricePeriod.mese => l10n.studioPricePeriodMonth,
        PricePeriod.settimana => l10n.studioPricePeriodWeek,
        PricePeriod.giorno => l10n.studioPricePeriodDay,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            borderRadius: CasacrewRadius.brField,
            onTap: _pickCoverPhoto,
            child: CrewGlass(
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
          ),
          if (widget.data.canOpenListing) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewButton(
              label: l10n.studioRefreshPhotoFromLink,
              icon: Icons.refresh_rounded,
              style: CrewButtonStyle.secondary,
              expand: true,
              loading: widget.isLoading,
              enabled: !widget.isLoading,
              onPressed: () =>
                  widget.onIntent(const StudioRefreshCoverPhotoRequested()),
            ),
          ],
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
                child: CrewSelectField<ListingContract>(
                  label: l10n.studioContractLabel,
                  value: widget.data.contract,
                  items: [
                    DropdownMenuItem(
                      value: ListingContract.vendita,
                      child: Text(l10n.studioContractSale),
                    ),
                    DropdownMenuItem(
                      value: ListingContract.affitto,
                      child: Text(l10n.studioContractRent),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      widget.onIntent(StudioFieldChanged(contract: v));
                    }
                  },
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
                  hintText: '180',
                  keyboardType: TextInputType.number,
                  onChanged: (v) => widget.onIntent(StudioFieldChanged(sqm: v)),
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              Expanded(
                child: CrewTextField(
                  label: l10n.studioRoomsLabel,
                  controller: _roomsController,
                  hintText: '5',
                  keyboardType: TextInputType.number,
                  onChanged: (v) =>
                      widget.onIntent(StudioFieldChanged(rooms: v)),
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              Expanded(
                child: CrewTextField(
                  label: l10n.studioBathsLabel,
                  controller: _bathsController,
                  hintText: '3',
                  keyboardType: TextInputType.number,
                  onChanged: (v) =>
                      widget.onIntent(StudioFieldChanged(baths: v)),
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
                  onChanged: (v) =>
                      widget.onIntent(StudioFieldChanged(price: v)),
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              Expanded(
                child: CrewSelectField<PricePeriod>(
                  label: l10n.studioPricePeriodLabel,
                  value: widget.data.pricePeriod,
                  items: [
                    for (final period in PricePeriod.values)
                      DropdownMenuItem(
                        value: period,
                        child: Text(_pricePeriodLabel(l10n, period)),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      widget.onIntent(StudioFieldChanged(pricePeriod: v));
                    }
                  },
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
                  hintText: l10n.studioEnergyHint,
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
  }
}
