import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/studio_event.dart';
import '../../uimodel/studio_enum_l10n.dart';
import '../../uimodel/studio_image_kind.dart';
import '../../uimodel/studio_state.dart';
import '../studio_image_picker.dart';
import 'studio_photo_resolution_badge.dart';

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
    final ref = await pickValidatedStudioImage(
      context,
      kind: StudioImageKind.propertyPhoto,
    );
    if (ref == null || !mounted) return;
    widget.onIntent(StudioCoverPhotoSelected(ref));
  }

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
          if (widget.data.coverImageUrl case final coverUrl?) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            StudioPhotoResolutionBadge(
              imageRef: coverUrl,
              format: widget.data.graphicFormat,
            ),
          ],
          if (widget.data.canOpenListing) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewButton(
              label: l10n.studioRefreshPhotoFromLink,
              icon: Icons.refresh_rounded,
              style: CrewButtonStyle.secondary,
              expand: true,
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
                    for (final contract in ListingContract.values)
                      DropdownMenuItem(
                        value: contract,
                        child: Text(contract.label(l10n)),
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
            maxLength: StudioFieldLimits.area,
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
                  maxLength: StudioFieldLimits.sqm,
                  errorText: widget.data.isSqmValid
                      ? null
                      : l10n.studioErrPositiveNumber,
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
                  maxLength: StudioFieldLimits.rooms,
                  errorText: widget.data.isRoomsValid
                      ? null
                      : l10n.studioErrPositiveInteger,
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
                  maxLength: StudioFieldLimits.baths,
                  errorText: widget.data.isBathsValid
                      ? null
                      : l10n.studioErrPositiveInteger,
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
                  maxLength: StudioFieldLimits.price,
                  errorText: widget.data.isPriceValid
                      ? null
                      : l10n.studioErrPositiveNumber,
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
                        child: Text(period.label(l10n)),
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
                  maxLength: StudioFieldLimits.energyClass,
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
                  maxLength: StudioFieldLimits.referenceCode,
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
