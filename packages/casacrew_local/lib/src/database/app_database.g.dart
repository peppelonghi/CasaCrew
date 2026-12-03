// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DraftTableTable extends DraftTable
    with TableInfo<$DraftTableTable, DraftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DraftTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncBaseMeta = const VerificationMeta(
    'syncBase',
  );
  @override
  late final GeneratedColumn<String> syncBase = GeneratedColumn<String>(
    'sync_base',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncIssueMeta = const VerificationMeta(
    'syncIssue',
  );
  @override
  late final GeneratedColumn<String> syncIssue = GeneratedColumn<String>(
    'sync_issue',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncIssueReasonMeta = const VerificationMeta(
    'syncIssueReason',
  );
  @override
  late final GeneratedColumn<String> syncIssueReason = GeneratedColumn<String>(
    'sync_issue_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncTheirsMeta = const VerificationMeta(
    'syncTheirs',
  );
  @override
  late final GeneratedColumn<String> syncTheirs = GeneratedColumn<String>(
    'sync_theirs',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _channelsMeta = const VerificationMeta(
    'channels',
  );
  @override
  late final GeneratedColumn<String> channels = GeneratedColumn<String>(
    'channels',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _formatMeta = const VerificationMeta('format');
  @override
  late final GeneratedColumn<String> format = GeneratedColumn<String>(
    'format',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _placementMeta = const VerificationMeta(
    'placement',
  );
  @override
  late final GeneratedColumn<String> placement = GeneratedColumn<String>(
    'placement',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<Uint8List> image = GeneratedColumn<Uint8List>(
    'image',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('property'),
  );
  static const VerificationMeta _topicMeta = const VerificationMeta('topic');
  @override
  late final GeneratedColumn<String> topic = GeneratedColumn<String>(
    'topic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contractMeta = const VerificationMeta(
    'contract',
  );
  @override
  late final GeneratedColumn<String> contract = GeneratedColumn<String>(
    'contract',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _areaMeta = const VerificationMeta('area');
  @override
  late final GeneratedColumn<String> area = GeneratedColumn<String>(
    'area',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sqmMeta = const VerificationMeta('sqm');
  @override
  late final GeneratedColumn<String> sqm = GeneratedColumn<String>(
    'sqm',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roomsMeta = const VerificationMeta('rooms');
  @override
  late final GeneratedColumn<String> rooms = GeneratedColumn<String>(
    'rooms',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bathsMeta = const VerificationMeta('baths');
  @override
  late final GeneratedColumn<String> baths = GeneratedColumn<String>(
    'baths',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<String> price = GeneratedColumn<String>(
    'price',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pricePeriodMeta = const VerificationMeta(
    'pricePeriod',
  );
  @override
  late final GeneratedColumn<String> pricePeriod = GeneratedColumn<String>(
    'price_period',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _energyClassMeta = const VerificationMeta(
    'energyClass',
  );
  @override
  late final GeneratedColumn<String> energyClass = GeneratedColumn<String>(
    'energy_class',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceCodeMeta = const VerificationMeta(
    'referenceCode',
  );
  @override
  late final GeneratedColumn<String> referenceCode = GeneratedColumn<String>(
    'reference_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coverImageUrlMeta = const VerificationMeta(
    'coverImageUrl',
  );
  @override
  late final GeneratedColumn<String> coverImageUrl = GeneratedColumn<String>(
    'cover_image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _importedSourceUrlMeta = const VerificationMeta(
    'importedSourceUrl',
  );
  @override
  late final GeneratedColumn<String> importedSourceUrl =
      GeneratedColumn<String>(
        'imported_source_url',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropXMeta = const VerificationMeta('cropX');
  @override
  late final GeneratedColumn<double> cropX = GeneratedColumn<double>(
    'crop_x',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropYMeta = const VerificationMeta('cropY');
  @override
  late final GeneratedColumn<double> cropY = GeneratedColumn<double>(
    'crop_y',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _showPriceMeta = const VerificationMeta(
    'showPrice',
  );
  @override
  late final GeneratedColumn<bool> showPrice = GeneratedColumn<bool>(
    'show_price',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_price" IN (0, 1))',
    ),
  );
  static const VerificationMeta _showFactsMeta = const VerificationMeta(
    'showFacts',
  );
  @override
  late final GeneratedColumn<bool> showFacts = GeneratedColumn<bool>(
    'show_facts',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_facts" IN (0, 1))',
    ),
  );
  static const VerificationMeta _postKindMeta = const VerificationMeta(
    'postKind',
  );
  @override
  late final GeneratedColumn<String> postKind = GeneratedColumn<String>(
    'post_kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openHouseDateMeta = const VerificationMeta(
    'openHouseDate',
  );
  @override
  late final GeneratedColumn<String> openHouseDate = GeneratedColumn<String>(
    'open_house_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openHouseStartMeta = const VerificationMeta(
    'openHouseStart',
  );
  @override
  late final GeneratedColumn<String> openHouseStart = GeneratedColumn<String>(
    'open_house_start',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openHouseEndMeta = const VerificationMeta(
    'openHouseEnd',
  );
  @override
  late final GeneratedColumn<String> openHouseEnd = GeneratedColumn<String>(
    'open_house_end',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _soldInDaysMeta = const VerificationMeta(
    'soldInDays',
  );
  @override
  late final GeneratedColumn<String> soldInDays = GeneratedColumn<String>(
    'sold_in_days',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandNameMeta = const VerificationMeta(
    'brandName',
  );
  @override
  late final GeneratedColumn<String> brandName = GeneratedColumn<String>(
    'brand_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandRoleMeta = const VerificationMeta(
    'brandRole',
  );
  @override
  late final GeneratedColumn<String> brandRole = GeneratedColumn<String>(
    'brand_role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandContactMeta = const VerificationMeta(
    'brandContact',
  );
  @override
  late final GeneratedColumn<String> brandContact = GeneratedColumn<String>(
    'brand_contact',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _signatureTextMeta = const VerificationMeta(
    'signatureText',
  );
  @override
  late final GeneratedColumn<String> signatureText = GeneratedColumn<String>(
    'signature_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portraitUrlMeta = const VerificationMeta(
    'portraitUrl',
  );
  @override
  late final GeneratedColumn<String> portraitUrl = GeneratedColumn<String>(
    'portrait_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portraitScaleMeta = const VerificationMeta(
    'portraitScale',
  );
  @override
  late final GeneratedColumn<double> portraitScale = GeneratedColumn<double>(
    'portrait_scale',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portraitXMeta = const VerificationMeta(
    'portraitX',
  );
  @override
  late final GeneratedColumn<double> portraitX = GeneratedColumn<double>(
    'portrait_x',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portraitYMeta = const VerificationMeta(
    'portraitY',
  );
  @override
  late final GeneratedColumn<double> portraitY = GeneratedColumn<double>(
    'portrait_y',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoUrlMeta = const VerificationMeta(
    'logoUrl',
  );
  @override
  late final GeneratedColumn<String> logoUrl = GeneratedColumn<String>(
    'logo_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoOnDarkMeta = const VerificationMeta(
    'logoOnDark',
  );
  @override
  late final GeneratedColumn<bool> logoOnDark = GeneratedColumn<bool>(
    'logo_on_dark',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("logo_on_dark" IN (0, 1))',
    ),
  );
  static const VerificationMeta _editedAtMeta = const VerificationMeta(
    'editedAt',
  );
  @override
  late final GeneratedColumn<String> editedAt = GeneratedColumn<String>(
    'edited_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    pending,
    syncBase,
    syncIssue,
    syncIssueReason,
    syncTheirs,
    id,
    caption,
    channels,
    format,
    placement,
    imagePath,
    image,
    kind,
    topic,
    body,
    title,
    contract,
    city,
    area,
    sqm,
    rooms,
    baths,
    price,
    pricePeriod,
    energyClass,
    referenceCode,
    coverImageUrl,
    importedSourceUrl,
    templateId,
    cropX,
    cropY,
    showPrice,
    showFacts,
    postKind,
    openHouseDate,
    openHouseStart,
    openHouseEnd,
    soldInDays,
    brandName,
    brandRole,
    brandContact,
    signatureText,
    portraitUrl,
    portraitScale,
    portraitX,
    portraitY,
    logoUrl,
    logoOnDark,
    editedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'draft_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<DraftRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    }
    if (data.containsKey('sync_base')) {
      context.handle(
        _syncBaseMeta,
        syncBase.isAcceptableOrUnknown(data['sync_base']!, _syncBaseMeta),
      );
    }
    if (data.containsKey('sync_issue')) {
      context.handle(
        _syncIssueMeta,
        syncIssue.isAcceptableOrUnknown(data['sync_issue']!, _syncIssueMeta),
      );
    }
    if (data.containsKey('sync_issue_reason')) {
      context.handle(
        _syncIssueReasonMeta,
        syncIssueReason.isAcceptableOrUnknown(
          data['sync_issue_reason']!,
          _syncIssueReasonMeta,
        ),
      );
    }
    if (data.containsKey('sync_theirs')) {
      context.handle(
        _syncTheirsMeta,
        syncTheirs.isAcceptableOrUnknown(data['sync_theirs']!, _syncTheirsMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    } else if (isInserting) {
      context.missing(_captionMeta);
    }
    if (data.containsKey('channels')) {
      context.handle(
        _channelsMeta,
        channels.isAcceptableOrUnknown(data['channels']!, _channelsMeta),
      );
    }
    if (data.containsKey('format')) {
      context.handle(
        _formatMeta,
        format.isAcceptableOrUnknown(data['format']!, _formatMeta),
      );
    } else if (isInserting) {
      context.missing(_formatMeta);
    }
    if (data.containsKey('placement')) {
      context.handle(
        _placementMeta,
        placement.isAcceptableOrUnknown(data['placement']!, _placementMeta),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('topic')) {
      context.handle(
        _topicMeta,
        topic.isAcceptableOrUnknown(data['topic']!, _topicMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('contract')) {
      context.handle(
        _contractMeta,
        contract.isAcceptableOrUnknown(data['contract']!, _contractMeta),
      );
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('area')) {
      context.handle(
        _areaMeta,
        area.isAcceptableOrUnknown(data['area']!, _areaMeta),
      );
    }
    if (data.containsKey('sqm')) {
      context.handle(
        _sqmMeta,
        sqm.isAcceptableOrUnknown(data['sqm']!, _sqmMeta),
      );
    }
    if (data.containsKey('rooms')) {
      context.handle(
        _roomsMeta,
        rooms.isAcceptableOrUnknown(data['rooms']!, _roomsMeta),
      );
    }
    if (data.containsKey('baths')) {
      context.handle(
        _bathsMeta,
        baths.isAcceptableOrUnknown(data['baths']!, _bathsMeta),
      );
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    }
    if (data.containsKey('price_period')) {
      context.handle(
        _pricePeriodMeta,
        pricePeriod.isAcceptableOrUnknown(
          data['price_period']!,
          _pricePeriodMeta,
        ),
      );
    }
    if (data.containsKey('energy_class')) {
      context.handle(
        _energyClassMeta,
        energyClass.isAcceptableOrUnknown(
          data['energy_class']!,
          _energyClassMeta,
        ),
      );
    }
    if (data.containsKey('reference_code')) {
      context.handle(
        _referenceCodeMeta,
        referenceCode.isAcceptableOrUnknown(
          data['reference_code']!,
          _referenceCodeMeta,
        ),
      );
    }
    if (data.containsKey('cover_image_url')) {
      context.handle(
        _coverImageUrlMeta,
        coverImageUrl.isAcceptableOrUnknown(
          data['cover_image_url']!,
          _coverImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('imported_source_url')) {
      context.handle(
        _importedSourceUrlMeta,
        importedSourceUrl.isAcceptableOrUnknown(
          data['imported_source_url']!,
          _importedSourceUrlMeta,
        ),
      );
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    }
    if (data.containsKey('crop_x')) {
      context.handle(
        _cropXMeta,
        cropX.isAcceptableOrUnknown(data['crop_x']!, _cropXMeta),
      );
    }
    if (data.containsKey('crop_y')) {
      context.handle(
        _cropYMeta,
        cropY.isAcceptableOrUnknown(data['crop_y']!, _cropYMeta),
      );
    }
    if (data.containsKey('show_price')) {
      context.handle(
        _showPriceMeta,
        showPrice.isAcceptableOrUnknown(data['show_price']!, _showPriceMeta),
      );
    }
    if (data.containsKey('show_facts')) {
      context.handle(
        _showFactsMeta,
        showFacts.isAcceptableOrUnknown(data['show_facts']!, _showFactsMeta),
      );
    }
    if (data.containsKey('post_kind')) {
      context.handle(
        _postKindMeta,
        postKind.isAcceptableOrUnknown(data['post_kind']!, _postKindMeta),
      );
    }
    if (data.containsKey('open_house_date')) {
      context.handle(
        _openHouseDateMeta,
        openHouseDate.isAcceptableOrUnknown(
          data['open_house_date']!,
          _openHouseDateMeta,
        ),
      );
    }
    if (data.containsKey('open_house_start')) {
      context.handle(
        _openHouseStartMeta,
        openHouseStart.isAcceptableOrUnknown(
          data['open_house_start']!,
          _openHouseStartMeta,
        ),
      );
    }
    if (data.containsKey('open_house_end')) {
      context.handle(
        _openHouseEndMeta,
        openHouseEnd.isAcceptableOrUnknown(
          data['open_house_end']!,
          _openHouseEndMeta,
        ),
      );
    }
    if (data.containsKey('sold_in_days')) {
      context.handle(
        _soldInDaysMeta,
        soldInDays.isAcceptableOrUnknown(
          data['sold_in_days']!,
          _soldInDaysMeta,
        ),
      );
    }
    if (data.containsKey('brand_name')) {
      context.handle(
        _brandNameMeta,
        brandName.isAcceptableOrUnknown(data['brand_name']!, _brandNameMeta),
      );
    }
    if (data.containsKey('brand_role')) {
      context.handle(
        _brandRoleMeta,
        brandRole.isAcceptableOrUnknown(data['brand_role']!, _brandRoleMeta),
      );
    }
    if (data.containsKey('brand_contact')) {
      context.handle(
        _brandContactMeta,
        brandContact.isAcceptableOrUnknown(
          data['brand_contact']!,
          _brandContactMeta,
        ),
      );
    }
    if (data.containsKey('signature_text')) {
      context.handle(
        _signatureTextMeta,
        signatureText.isAcceptableOrUnknown(
          data['signature_text']!,
          _signatureTextMeta,
        ),
      );
    }
    if (data.containsKey('portrait_url')) {
      context.handle(
        _portraitUrlMeta,
        portraitUrl.isAcceptableOrUnknown(
          data['portrait_url']!,
          _portraitUrlMeta,
        ),
      );
    }
    if (data.containsKey('portrait_scale')) {
      context.handle(
        _portraitScaleMeta,
        portraitScale.isAcceptableOrUnknown(
          data['portrait_scale']!,
          _portraitScaleMeta,
        ),
      );
    }
    if (data.containsKey('portrait_x')) {
      context.handle(
        _portraitXMeta,
        portraitX.isAcceptableOrUnknown(data['portrait_x']!, _portraitXMeta),
      );
    }
    if (data.containsKey('portrait_y')) {
      context.handle(
        _portraitYMeta,
        portraitY.isAcceptableOrUnknown(data['portrait_y']!, _portraitYMeta),
      );
    }
    if (data.containsKey('logo_url')) {
      context.handle(
        _logoUrlMeta,
        logoUrl.isAcceptableOrUnknown(data['logo_url']!, _logoUrlMeta),
      );
    }
    if (data.containsKey('logo_on_dark')) {
      context.handle(
        _logoOnDarkMeta,
        logoOnDark.isAcceptableOrUnknown(
          data['logo_on_dark']!,
          _logoOnDarkMeta,
        ),
      );
    }
    if (data.containsKey('edited_at')) {
      context.handle(
        _editedAtMeta,
        editedAt.isAcceptableOrUnknown(data['edited_at']!, _editedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DraftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DraftRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
      syncBase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_base'],
      ),
      syncIssue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_issue'],
      ),
      syncIssueReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_issue_reason'],
      ),
      syncTheirs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_theirs'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      )!,
      channels: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channels'],
      )!,
      format: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}format'],
      )!,
      placement: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}placement'],
      ),
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}image'],
      ),
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      topic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic'],
      ),
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      contract: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contract'],
      ),
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      ),
      area: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}area'],
      ),
      sqm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sqm'],
      ),
      rooms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rooms'],
      ),
      baths: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}baths'],
      ),
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price'],
      ),
      pricePeriod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price_period'],
      ),
      energyClass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}energy_class'],
      ),
      referenceCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_code'],
      ),
      coverImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_image_url'],
      ),
      importedSourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}imported_source_url'],
      ),
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      ),
      cropX: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}crop_x'],
      ),
      cropY: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}crop_y'],
      ),
      showPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_price'],
      ),
      showFacts: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_facts'],
      ),
      postKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}post_kind'],
      ),
      openHouseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}open_house_date'],
      ),
      openHouseStart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}open_house_start'],
      ),
      openHouseEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}open_house_end'],
      ),
      soldInDays: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sold_in_days'],
      ),
      brandName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_name'],
      ),
      brandRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_role'],
      ),
      brandContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_contact'],
      ),
      signatureText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_text'],
      ),
      portraitUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portrait_url'],
      ),
      portraitScale: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}portrait_scale'],
      ),
      portraitX: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}portrait_x'],
      ),
      portraitY: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}portrait_y'],
      ),
      logoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_url'],
      ),
      logoOnDark: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}logo_on_dark'],
      ),
      editedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}edited_at'],
      ),
    );
  }

  @override
  $DraftTableTable createAlias(String alias) {
    return $DraftTableTable(attachedDatabase, alias);
  }
}

class DraftRow extends DataClass implements Insertable<DraftRow> {
  final String? updatedAt;
  final String? updatedBy;
  final String? deletedAt;
  final bool pending;
  final String? syncBase;
  final String? syncIssue;
  final String? syncIssueReason;
  final String? syncTheirs;
  final String id;
  final String caption;

  /// Canali separati da virgola (`instagram,facebook`).
  final String channels;

  /// Come su Supabase: `quadrato`, `verticale`, `storia`.
  final String format;

  /// `feed`, `story` o null.
  final String? placement;

  /// Percorso della grafica nello Storage, dopo il caricamento.
  final String? imagePath;

  /// La grafica sul dispositivo: resta anche dopo il caricamento, così
  /// l'elenco la mostra senza rete. Non viaggia col sync.
  final Uint8List? image;

  /// Come su Supabase: `property` o `topic`.
  final String kind;

  /// `curiosita`, `consigli_vendita`, `consigli_acquisto` (solo `topic`).
  final String? topic;

  /// Testo breve sulla grafica (solo `topic`).
  final String? body;
  final String? title;
  final String? contract;
  final String? city;
  final String? area;
  final String? sqm;
  final String? rooms;
  final String? baths;
  final String? price;
  final String? pricePeriod;
  final String? energyClass;
  final String? referenceCode;
  final String? coverImageUrl;
  final String? importedSourceUrl;
  final String? templateId;
  final double? cropX;
  final double? cropY;
  final bool? showPrice;
  final bool? showFacts;
  final String? postKind;
  final String? openHouseDate;
  final String? openHouseStart;
  final String? openHouseEnd;
  final String? soldInDays;
  final String? brandName;
  final String? brandRole;
  final String? brandContact;
  final String? signatureText;
  final String? portraitUrl;
  final double? portraitScale;
  final double? portraitX;
  final double? portraitY;
  final String? logoUrl;
  final bool? logoOnDark;

  /// Ultima modifica, ISO 8601 (ordine dell'elenco).
  final String? editedAt;
  const DraftRow({
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    required this.pending,
    this.syncBase,
    this.syncIssue,
    this.syncIssueReason,
    this.syncTheirs,
    required this.id,
    required this.caption,
    required this.channels,
    required this.format,
    this.placement,
    this.imagePath,
    this.image,
    required this.kind,
    this.topic,
    this.body,
    this.title,
    this.contract,
    this.city,
    this.area,
    this.sqm,
    this.rooms,
    this.baths,
    this.price,
    this.pricePeriod,
    this.energyClass,
    this.referenceCode,
    this.coverImageUrl,
    this.importedSourceUrl,
    this.templateId,
    this.cropX,
    this.cropY,
    this.showPrice,
    this.showFacts,
    this.postKind,
    this.openHouseDate,
    this.openHouseStart,
    this.openHouseEnd,
    this.soldInDays,
    this.brandName,
    this.brandRole,
    this.brandContact,
    this.signatureText,
    this.portraitUrl,
    this.portraitScale,
    this.portraitX,
    this.portraitY,
    this.logoUrl,
    this.logoOnDark,
    this.editedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['pending'] = Variable<bool>(pending);
    if (!nullToAbsent || syncBase != null) {
      map['sync_base'] = Variable<String>(syncBase);
    }
    if (!nullToAbsent || syncIssue != null) {
      map['sync_issue'] = Variable<String>(syncIssue);
    }
    if (!nullToAbsent || syncIssueReason != null) {
      map['sync_issue_reason'] = Variable<String>(syncIssueReason);
    }
    if (!nullToAbsent || syncTheirs != null) {
      map['sync_theirs'] = Variable<String>(syncTheirs);
    }
    map['id'] = Variable<String>(id);
    map['caption'] = Variable<String>(caption);
    map['channels'] = Variable<String>(channels);
    map['format'] = Variable<String>(format);
    if (!nullToAbsent || placement != null) {
      map['placement'] = Variable<String>(placement);
    }
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    if (!nullToAbsent || image != null) {
      map['image'] = Variable<Uint8List>(image);
    }
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || topic != null) {
      map['topic'] = Variable<String>(topic);
    }
    if (!nullToAbsent || body != null) {
      map['body'] = Variable<String>(body);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || contract != null) {
      map['contract'] = Variable<String>(contract);
    }
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    if (!nullToAbsent || area != null) {
      map['area'] = Variable<String>(area);
    }
    if (!nullToAbsent || sqm != null) {
      map['sqm'] = Variable<String>(sqm);
    }
    if (!nullToAbsent || rooms != null) {
      map['rooms'] = Variable<String>(rooms);
    }
    if (!nullToAbsent || baths != null) {
      map['baths'] = Variable<String>(baths);
    }
    if (!nullToAbsent || price != null) {
      map['price'] = Variable<String>(price);
    }
    if (!nullToAbsent || pricePeriod != null) {
      map['price_period'] = Variable<String>(pricePeriod);
    }
    if (!nullToAbsent || energyClass != null) {
      map['energy_class'] = Variable<String>(energyClass);
    }
    if (!nullToAbsent || referenceCode != null) {
      map['reference_code'] = Variable<String>(referenceCode);
    }
    if (!nullToAbsent || coverImageUrl != null) {
      map['cover_image_url'] = Variable<String>(coverImageUrl);
    }
    if (!nullToAbsent || importedSourceUrl != null) {
      map['imported_source_url'] = Variable<String>(importedSourceUrl);
    }
    if (!nullToAbsent || templateId != null) {
      map['template_id'] = Variable<String>(templateId);
    }
    if (!nullToAbsent || cropX != null) {
      map['crop_x'] = Variable<double>(cropX);
    }
    if (!nullToAbsent || cropY != null) {
      map['crop_y'] = Variable<double>(cropY);
    }
    if (!nullToAbsent || showPrice != null) {
      map['show_price'] = Variable<bool>(showPrice);
    }
    if (!nullToAbsent || showFacts != null) {
      map['show_facts'] = Variable<bool>(showFacts);
    }
    if (!nullToAbsent || postKind != null) {
      map['post_kind'] = Variable<String>(postKind);
    }
    if (!nullToAbsent || openHouseDate != null) {
      map['open_house_date'] = Variable<String>(openHouseDate);
    }
    if (!nullToAbsent || openHouseStart != null) {
      map['open_house_start'] = Variable<String>(openHouseStart);
    }
    if (!nullToAbsent || openHouseEnd != null) {
      map['open_house_end'] = Variable<String>(openHouseEnd);
    }
    if (!nullToAbsent || soldInDays != null) {
      map['sold_in_days'] = Variable<String>(soldInDays);
    }
    if (!nullToAbsent || brandName != null) {
      map['brand_name'] = Variable<String>(brandName);
    }
    if (!nullToAbsent || brandRole != null) {
      map['brand_role'] = Variable<String>(brandRole);
    }
    if (!nullToAbsent || brandContact != null) {
      map['brand_contact'] = Variable<String>(brandContact);
    }
    if (!nullToAbsent || signatureText != null) {
      map['signature_text'] = Variable<String>(signatureText);
    }
    if (!nullToAbsent || portraitUrl != null) {
      map['portrait_url'] = Variable<String>(portraitUrl);
    }
    if (!nullToAbsent || portraitScale != null) {
      map['portrait_scale'] = Variable<double>(portraitScale);
    }
    if (!nullToAbsent || portraitX != null) {
      map['portrait_x'] = Variable<double>(portraitX);
    }
    if (!nullToAbsent || portraitY != null) {
      map['portrait_y'] = Variable<double>(portraitY);
    }
    if (!nullToAbsent || logoUrl != null) {
      map['logo_url'] = Variable<String>(logoUrl);
    }
    if (!nullToAbsent || logoOnDark != null) {
      map['logo_on_dark'] = Variable<bool>(logoOnDark);
    }
    if (!nullToAbsent || editedAt != null) {
      map['edited_at'] = Variable<String>(editedAt);
    }
    return map;
  }

  DraftTableCompanion toCompanion(bool nullToAbsent) {
    return DraftTableCompanion(
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      pending: Value(pending),
      syncBase: syncBase == null && nullToAbsent
          ? const Value.absent()
          : Value(syncBase),
      syncIssue: syncIssue == null && nullToAbsent
          ? const Value.absent()
          : Value(syncIssue),
      syncIssueReason: syncIssueReason == null && nullToAbsent
          ? const Value.absent()
          : Value(syncIssueReason),
      syncTheirs: syncTheirs == null && nullToAbsent
          ? const Value.absent()
          : Value(syncTheirs),
      id: Value(id),
      caption: Value(caption),
      channels: Value(channels),
      format: Value(format),
      placement: placement == null && nullToAbsent
          ? const Value.absent()
          : Value(placement),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      image: image == null && nullToAbsent
          ? const Value.absent()
          : Value(image),
      kind: Value(kind),
      topic: topic == null && nullToAbsent
          ? const Value.absent()
          : Value(topic),
      body: body == null && nullToAbsent ? const Value.absent() : Value(body),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      contract: contract == null && nullToAbsent
          ? const Value.absent()
          : Value(contract),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      area: area == null && nullToAbsent ? const Value.absent() : Value(area),
      sqm: sqm == null && nullToAbsent ? const Value.absent() : Value(sqm),
      rooms: rooms == null && nullToAbsent
          ? const Value.absent()
          : Value(rooms),
      baths: baths == null && nullToAbsent
          ? const Value.absent()
          : Value(baths),
      price: price == null && nullToAbsent
          ? const Value.absent()
          : Value(price),
      pricePeriod: pricePeriod == null && nullToAbsent
          ? const Value.absent()
          : Value(pricePeriod),
      energyClass: energyClass == null && nullToAbsent
          ? const Value.absent()
          : Value(energyClass),
      referenceCode: referenceCode == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceCode),
      coverImageUrl: coverImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(coverImageUrl),
      importedSourceUrl: importedSourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(importedSourceUrl),
      templateId: templateId == null && nullToAbsent
          ? const Value.absent()
          : Value(templateId),
      cropX: cropX == null && nullToAbsent
          ? const Value.absent()
          : Value(cropX),
      cropY: cropY == null && nullToAbsent
          ? const Value.absent()
          : Value(cropY),
      showPrice: showPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(showPrice),
      showFacts: showFacts == null && nullToAbsent
          ? const Value.absent()
          : Value(showFacts),
      postKind: postKind == null && nullToAbsent
          ? const Value.absent()
          : Value(postKind),
      openHouseDate: openHouseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(openHouseDate),
      openHouseStart: openHouseStart == null && nullToAbsent
          ? const Value.absent()
          : Value(openHouseStart),
      openHouseEnd: openHouseEnd == null && nullToAbsent
          ? const Value.absent()
          : Value(openHouseEnd),
      soldInDays: soldInDays == null && nullToAbsent
          ? const Value.absent()
          : Value(soldInDays),
      brandName: brandName == null && nullToAbsent
          ? const Value.absent()
          : Value(brandName),
      brandRole: brandRole == null && nullToAbsent
          ? const Value.absent()
          : Value(brandRole),
      brandContact: brandContact == null && nullToAbsent
          ? const Value.absent()
          : Value(brandContact),
      signatureText: signatureText == null && nullToAbsent
          ? const Value.absent()
          : Value(signatureText),
      portraitUrl: portraitUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(portraitUrl),
      portraitScale: portraitScale == null && nullToAbsent
          ? const Value.absent()
          : Value(portraitScale),
      portraitX: portraitX == null && nullToAbsent
          ? const Value.absent()
          : Value(portraitX),
      portraitY: portraitY == null && nullToAbsent
          ? const Value.absent()
          : Value(portraitY),
      logoUrl: logoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(logoUrl),
      logoOnDark: logoOnDark == null && nullToAbsent
          ? const Value.absent()
          : Value(logoOnDark),
      editedAt: editedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(editedAt),
    );
  }

  factory DraftRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DraftRow(
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      pending: serializer.fromJson<bool>(json['pending']),
      syncBase: serializer.fromJson<String?>(json['syncBase']),
      syncIssue: serializer.fromJson<String?>(json['syncIssue']),
      syncIssueReason: serializer.fromJson<String?>(json['syncIssueReason']),
      syncTheirs: serializer.fromJson<String?>(json['syncTheirs']),
      id: serializer.fromJson<String>(json['id']),
      caption: serializer.fromJson<String>(json['caption']),
      channels: serializer.fromJson<String>(json['channels']),
      format: serializer.fromJson<String>(json['format']),
      placement: serializer.fromJson<String?>(json['placement']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      image: serializer.fromJson<Uint8List?>(json['image']),
      kind: serializer.fromJson<String>(json['kind']),
      topic: serializer.fromJson<String?>(json['topic']),
      body: serializer.fromJson<String?>(json['body']),
      title: serializer.fromJson<String?>(json['title']),
      contract: serializer.fromJson<String?>(json['contract']),
      city: serializer.fromJson<String?>(json['city']),
      area: serializer.fromJson<String?>(json['area']),
      sqm: serializer.fromJson<String?>(json['sqm']),
      rooms: serializer.fromJson<String?>(json['rooms']),
      baths: serializer.fromJson<String?>(json['baths']),
      price: serializer.fromJson<String?>(json['price']),
      pricePeriod: serializer.fromJson<String?>(json['pricePeriod']),
      energyClass: serializer.fromJson<String?>(json['energyClass']),
      referenceCode: serializer.fromJson<String?>(json['referenceCode']),
      coverImageUrl: serializer.fromJson<String?>(json['coverImageUrl']),
      importedSourceUrl: serializer.fromJson<String?>(
        json['importedSourceUrl'],
      ),
      templateId: serializer.fromJson<String?>(json['templateId']),
      cropX: serializer.fromJson<double?>(json['cropX']),
      cropY: serializer.fromJson<double?>(json['cropY']),
      showPrice: serializer.fromJson<bool?>(json['showPrice']),
      showFacts: serializer.fromJson<bool?>(json['showFacts']),
      postKind: serializer.fromJson<String?>(json['postKind']),
      openHouseDate: serializer.fromJson<String?>(json['openHouseDate']),
      openHouseStart: serializer.fromJson<String?>(json['openHouseStart']),
      openHouseEnd: serializer.fromJson<String?>(json['openHouseEnd']),
      soldInDays: serializer.fromJson<String?>(json['soldInDays']),
      brandName: serializer.fromJson<String?>(json['brandName']),
      brandRole: serializer.fromJson<String?>(json['brandRole']),
      brandContact: serializer.fromJson<String?>(json['brandContact']),
      signatureText: serializer.fromJson<String?>(json['signatureText']),
      portraitUrl: serializer.fromJson<String?>(json['portraitUrl']),
      portraitScale: serializer.fromJson<double?>(json['portraitScale']),
      portraitX: serializer.fromJson<double?>(json['portraitX']),
      portraitY: serializer.fromJson<double?>(json['portraitY']),
      logoUrl: serializer.fromJson<String?>(json['logoUrl']),
      logoOnDark: serializer.fromJson<bool?>(json['logoOnDark']),
      editedAt: serializer.fromJson<String?>(json['editedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'pending': serializer.toJson<bool>(pending),
      'syncBase': serializer.toJson<String?>(syncBase),
      'syncIssue': serializer.toJson<String?>(syncIssue),
      'syncIssueReason': serializer.toJson<String?>(syncIssueReason),
      'syncTheirs': serializer.toJson<String?>(syncTheirs),
      'id': serializer.toJson<String>(id),
      'caption': serializer.toJson<String>(caption),
      'channels': serializer.toJson<String>(channels),
      'format': serializer.toJson<String>(format),
      'placement': serializer.toJson<String?>(placement),
      'imagePath': serializer.toJson<String?>(imagePath),
      'image': serializer.toJson<Uint8List?>(image),
      'kind': serializer.toJson<String>(kind),
      'topic': serializer.toJson<String?>(topic),
      'body': serializer.toJson<String?>(body),
      'title': serializer.toJson<String?>(title),
      'contract': serializer.toJson<String?>(contract),
      'city': serializer.toJson<String?>(city),
      'area': serializer.toJson<String?>(area),
      'sqm': serializer.toJson<String?>(sqm),
      'rooms': serializer.toJson<String?>(rooms),
      'baths': serializer.toJson<String?>(baths),
      'price': serializer.toJson<String?>(price),
      'pricePeriod': serializer.toJson<String?>(pricePeriod),
      'energyClass': serializer.toJson<String?>(energyClass),
      'referenceCode': serializer.toJson<String?>(referenceCode),
      'coverImageUrl': serializer.toJson<String?>(coverImageUrl),
      'importedSourceUrl': serializer.toJson<String?>(importedSourceUrl),
      'templateId': serializer.toJson<String?>(templateId),
      'cropX': serializer.toJson<double?>(cropX),
      'cropY': serializer.toJson<double?>(cropY),
      'showPrice': serializer.toJson<bool?>(showPrice),
      'showFacts': serializer.toJson<bool?>(showFacts),
      'postKind': serializer.toJson<String?>(postKind),
      'openHouseDate': serializer.toJson<String?>(openHouseDate),
      'openHouseStart': serializer.toJson<String?>(openHouseStart),
      'openHouseEnd': serializer.toJson<String?>(openHouseEnd),
      'soldInDays': serializer.toJson<String?>(soldInDays),
      'brandName': serializer.toJson<String?>(brandName),
      'brandRole': serializer.toJson<String?>(brandRole),
      'brandContact': serializer.toJson<String?>(brandContact),
      'signatureText': serializer.toJson<String?>(signatureText),
      'portraitUrl': serializer.toJson<String?>(portraitUrl),
      'portraitScale': serializer.toJson<double?>(portraitScale),
      'portraitX': serializer.toJson<double?>(portraitX),
      'portraitY': serializer.toJson<double?>(portraitY),
      'logoUrl': serializer.toJson<String?>(logoUrl),
      'logoOnDark': serializer.toJson<bool?>(logoOnDark),
      'editedAt': serializer.toJson<String?>(editedAt),
    };
  }

  DraftRow copyWith({
    Value<String?> updatedAt = const Value.absent(),
    Value<String?> updatedBy = const Value.absent(),
    Value<String?> deletedAt = const Value.absent(),
    bool? pending,
    Value<String?> syncBase = const Value.absent(),
    Value<String?> syncIssue = const Value.absent(),
    Value<String?> syncIssueReason = const Value.absent(),
    Value<String?> syncTheirs = const Value.absent(),
    String? id,
    String? caption,
    String? channels,
    String? format,
    Value<String?> placement = const Value.absent(),
    Value<String?> imagePath = const Value.absent(),
    Value<Uint8List?> image = const Value.absent(),
    String? kind,
    Value<String?> topic = const Value.absent(),
    Value<String?> body = const Value.absent(),
    Value<String?> title = const Value.absent(),
    Value<String?> contract = const Value.absent(),
    Value<String?> city = const Value.absent(),
    Value<String?> area = const Value.absent(),
    Value<String?> sqm = const Value.absent(),
    Value<String?> rooms = const Value.absent(),
    Value<String?> baths = const Value.absent(),
    Value<String?> price = const Value.absent(),
    Value<String?> pricePeriod = const Value.absent(),
    Value<String?> energyClass = const Value.absent(),
    Value<String?> referenceCode = const Value.absent(),
    Value<String?> coverImageUrl = const Value.absent(),
    Value<String?> importedSourceUrl = const Value.absent(),
    Value<String?> templateId = const Value.absent(),
    Value<double?> cropX = const Value.absent(),
    Value<double?> cropY = const Value.absent(),
    Value<bool?> showPrice = const Value.absent(),
    Value<bool?> showFacts = const Value.absent(),
    Value<String?> postKind = const Value.absent(),
    Value<String?> openHouseDate = const Value.absent(),
    Value<String?> openHouseStart = const Value.absent(),
    Value<String?> openHouseEnd = const Value.absent(),
    Value<String?> soldInDays = const Value.absent(),
    Value<String?> brandName = const Value.absent(),
    Value<String?> brandRole = const Value.absent(),
    Value<String?> brandContact = const Value.absent(),
    Value<String?> signatureText = const Value.absent(),
    Value<String?> portraitUrl = const Value.absent(),
    Value<double?> portraitScale = const Value.absent(),
    Value<double?> portraitX = const Value.absent(),
    Value<double?> portraitY = const Value.absent(),
    Value<String?> logoUrl = const Value.absent(),
    Value<bool?> logoOnDark = const Value.absent(),
    Value<String?> editedAt = const Value.absent(),
  }) => DraftRow(
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    pending: pending ?? this.pending,
    syncBase: syncBase.present ? syncBase.value : this.syncBase,
    syncIssue: syncIssue.present ? syncIssue.value : this.syncIssue,
    syncIssueReason: syncIssueReason.present
        ? syncIssueReason.value
        : this.syncIssueReason,
    syncTheirs: syncTheirs.present ? syncTheirs.value : this.syncTheirs,
    id: id ?? this.id,
    caption: caption ?? this.caption,
    channels: channels ?? this.channels,
    format: format ?? this.format,
    placement: placement.present ? placement.value : this.placement,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    image: image.present ? image.value : this.image,
    kind: kind ?? this.kind,
    topic: topic.present ? topic.value : this.topic,
    body: body.present ? body.value : this.body,
    title: title.present ? title.value : this.title,
    contract: contract.present ? contract.value : this.contract,
    city: city.present ? city.value : this.city,
    area: area.present ? area.value : this.area,
    sqm: sqm.present ? sqm.value : this.sqm,
    rooms: rooms.present ? rooms.value : this.rooms,
    baths: baths.present ? baths.value : this.baths,
    price: price.present ? price.value : this.price,
    pricePeriod: pricePeriod.present ? pricePeriod.value : this.pricePeriod,
    energyClass: energyClass.present ? energyClass.value : this.energyClass,
    referenceCode: referenceCode.present
        ? referenceCode.value
        : this.referenceCode,
    coverImageUrl: coverImageUrl.present
        ? coverImageUrl.value
        : this.coverImageUrl,
    importedSourceUrl: importedSourceUrl.present
        ? importedSourceUrl.value
        : this.importedSourceUrl,
    templateId: templateId.present ? templateId.value : this.templateId,
    cropX: cropX.present ? cropX.value : this.cropX,
    cropY: cropY.present ? cropY.value : this.cropY,
    showPrice: showPrice.present ? showPrice.value : this.showPrice,
    showFacts: showFacts.present ? showFacts.value : this.showFacts,
    postKind: postKind.present ? postKind.value : this.postKind,
    openHouseDate: openHouseDate.present
        ? openHouseDate.value
        : this.openHouseDate,
    openHouseStart: openHouseStart.present
        ? openHouseStart.value
        : this.openHouseStart,
    openHouseEnd: openHouseEnd.present ? openHouseEnd.value : this.openHouseEnd,
    soldInDays: soldInDays.present ? soldInDays.value : this.soldInDays,
    brandName: brandName.present ? brandName.value : this.brandName,
    brandRole: brandRole.present ? brandRole.value : this.brandRole,
    brandContact: brandContact.present ? brandContact.value : this.brandContact,
    signatureText: signatureText.present
        ? signatureText.value
        : this.signatureText,
    portraitUrl: portraitUrl.present ? portraitUrl.value : this.portraitUrl,
    portraitScale: portraitScale.present
        ? portraitScale.value
        : this.portraitScale,
    portraitX: portraitX.present ? portraitX.value : this.portraitX,
    portraitY: portraitY.present ? portraitY.value : this.portraitY,
    logoUrl: logoUrl.present ? logoUrl.value : this.logoUrl,
    logoOnDark: logoOnDark.present ? logoOnDark.value : this.logoOnDark,
    editedAt: editedAt.present ? editedAt.value : this.editedAt,
  );
  DraftRow copyWithCompanion(DraftTableCompanion data) {
    return DraftRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      pending: data.pending.present ? data.pending.value : this.pending,
      syncBase: data.syncBase.present ? data.syncBase.value : this.syncBase,
      syncIssue: data.syncIssue.present ? data.syncIssue.value : this.syncIssue,
      syncIssueReason: data.syncIssueReason.present
          ? data.syncIssueReason.value
          : this.syncIssueReason,
      syncTheirs: data.syncTheirs.present
          ? data.syncTheirs.value
          : this.syncTheirs,
      id: data.id.present ? data.id.value : this.id,
      caption: data.caption.present ? data.caption.value : this.caption,
      channels: data.channels.present ? data.channels.value : this.channels,
      format: data.format.present ? data.format.value : this.format,
      placement: data.placement.present ? data.placement.value : this.placement,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      image: data.image.present ? data.image.value : this.image,
      kind: data.kind.present ? data.kind.value : this.kind,
      topic: data.topic.present ? data.topic.value : this.topic,
      body: data.body.present ? data.body.value : this.body,
      title: data.title.present ? data.title.value : this.title,
      contract: data.contract.present ? data.contract.value : this.contract,
      city: data.city.present ? data.city.value : this.city,
      area: data.area.present ? data.area.value : this.area,
      sqm: data.sqm.present ? data.sqm.value : this.sqm,
      rooms: data.rooms.present ? data.rooms.value : this.rooms,
      baths: data.baths.present ? data.baths.value : this.baths,
      price: data.price.present ? data.price.value : this.price,
      pricePeriod: data.pricePeriod.present
          ? data.pricePeriod.value
          : this.pricePeriod,
      energyClass: data.energyClass.present
          ? data.energyClass.value
          : this.energyClass,
      referenceCode: data.referenceCode.present
          ? data.referenceCode.value
          : this.referenceCode,
      coverImageUrl: data.coverImageUrl.present
          ? data.coverImageUrl.value
          : this.coverImageUrl,
      importedSourceUrl: data.importedSourceUrl.present
          ? data.importedSourceUrl.value
          : this.importedSourceUrl,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      cropX: data.cropX.present ? data.cropX.value : this.cropX,
      cropY: data.cropY.present ? data.cropY.value : this.cropY,
      showPrice: data.showPrice.present ? data.showPrice.value : this.showPrice,
      showFacts: data.showFacts.present ? data.showFacts.value : this.showFacts,
      postKind: data.postKind.present ? data.postKind.value : this.postKind,
      openHouseDate: data.openHouseDate.present
          ? data.openHouseDate.value
          : this.openHouseDate,
      openHouseStart: data.openHouseStart.present
          ? data.openHouseStart.value
          : this.openHouseStart,
      openHouseEnd: data.openHouseEnd.present
          ? data.openHouseEnd.value
          : this.openHouseEnd,
      soldInDays: data.soldInDays.present
          ? data.soldInDays.value
          : this.soldInDays,
      brandName: data.brandName.present ? data.brandName.value : this.brandName,
      brandRole: data.brandRole.present ? data.brandRole.value : this.brandRole,
      brandContact: data.brandContact.present
          ? data.brandContact.value
          : this.brandContact,
      signatureText: data.signatureText.present
          ? data.signatureText.value
          : this.signatureText,
      portraitUrl: data.portraitUrl.present
          ? data.portraitUrl.value
          : this.portraitUrl,
      portraitScale: data.portraitScale.present
          ? data.portraitScale.value
          : this.portraitScale,
      portraitX: data.portraitX.present ? data.portraitX.value : this.portraitX,
      portraitY: data.portraitY.present ? data.portraitY.value : this.portraitY,
      logoUrl: data.logoUrl.present ? data.logoUrl.value : this.logoUrl,
      logoOnDark: data.logoOnDark.present
          ? data.logoOnDark.value
          : this.logoOnDark,
      editedAt: data.editedAt.present ? data.editedAt.value : this.editedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DraftRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('pending: $pending, ')
          ..write('syncBase: $syncBase, ')
          ..write('syncIssue: $syncIssue, ')
          ..write('syncIssueReason: $syncIssueReason, ')
          ..write('syncTheirs: $syncTheirs, ')
          ..write('id: $id, ')
          ..write('caption: $caption, ')
          ..write('channels: $channels, ')
          ..write('format: $format, ')
          ..write('placement: $placement, ')
          ..write('imagePath: $imagePath, ')
          ..write('image: $image, ')
          ..write('kind: $kind, ')
          ..write('topic: $topic, ')
          ..write('body: $body, ')
          ..write('title: $title, ')
          ..write('contract: $contract, ')
          ..write('city: $city, ')
          ..write('area: $area, ')
          ..write('sqm: $sqm, ')
          ..write('rooms: $rooms, ')
          ..write('baths: $baths, ')
          ..write('price: $price, ')
          ..write('pricePeriod: $pricePeriod, ')
          ..write('energyClass: $energyClass, ')
          ..write('referenceCode: $referenceCode, ')
          ..write('coverImageUrl: $coverImageUrl, ')
          ..write('importedSourceUrl: $importedSourceUrl, ')
          ..write('templateId: $templateId, ')
          ..write('cropX: $cropX, ')
          ..write('cropY: $cropY, ')
          ..write('showPrice: $showPrice, ')
          ..write('showFacts: $showFacts, ')
          ..write('postKind: $postKind, ')
          ..write('openHouseDate: $openHouseDate, ')
          ..write('openHouseStart: $openHouseStart, ')
          ..write('openHouseEnd: $openHouseEnd, ')
          ..write('soldInDays: $soldInDays, ')
          ..write('brandName: $brandName, ')
          ..write('brandRole: $brandRole, ')
          ..write('brandContact: $brandContact, ')
          ..write('signatureText: $signatureText, ')
          ..write('portraitUrl: $portraitUrl, ')
          ..write('portraitScale: $portraitScale, ')
          ..write('portraitX: $portraitX, ')
          ..write('portraitY: $portraitY, ')
          ..write('logoUrl: $logoUrl, ')
          ..write('logoOnDark: $logoOnDark, ')
          ..write('editedAt: $editedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    updatedAt,
    updatedBy,
    deletedAt,
    pending,
    syncBase,
    syncIssue,
    syncIssueReason,
    syncTheirs,
    id,
    caption,
    channels,
    format,
    placement,
    imagePath,
    $driftBlobEquality.hash(image),
    kind,
    topic,
    body,
    title,
    contract,
    city,
    area,
    sqm,
    rooms,
    baths,
    price,
    pricePeriod,
    energyClass,
    referenceCode,
    coverImageUrl,
    importedSourceUrl,
    templateId,
    cropX,
    cropY,
    showPrice,
    showFacts,
    postKind,
    openHouseDate,
    openHouseStart,
    openHouseEnd,
    soldInDays,
    brandName,
    brandRole,
    brandContact,
    signatureText,
    portraitUrl,
    portraitScale,
    portraitX,
    portraitY,
    logoUrl,
    logoOnDark,
    editedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DraftRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.pending == this.pending &&
          other.syncBase == this.syncBase &&
          other.syncIssue == this.syncIssue &&
          other.syncIssueReason == this.syncIssueReason &&
          other.syncTheirs == this.syncTheirs &&
          other.id == this.id &&
          other.caption == this.caption &&
          other.channels == this.channels &&
          other.format == this.format &&
          other.placement == this.placement &&
          other.imagePath == this.imagePath &&
          $driftBlobEquality.equals(other.image, this.image) &&
          other.kind == this.kind &&
          other.topic == this.topic &&
          other.body == this.body &&
          other.title == this.title &&
          other.contract == this.contract &&
          other.city == this.city &&
          other.area == this.area &&
          other.sqm == this.sqm &&
          other.rooms == this.rooms &&
          other.baths == this.baths &&
          other.price == this.price &&
          other.pricePeriod == this.pricePeriod &&
          other.energyClass == this.energyClass &&
          other.referenceCode == this.referenceCode &&
          other.coverImageUrl == this.coverImageUrl &&
          other.importedSourceUrl == this.importedSourceUrl &&
          other.templateId == this.templateId &&
          other.cropX == this.cropX &&
          other.cropY == this.cropY &&
          other.showPrice == this.showPrice &&
          other.showFacts == this.showFacts &&
          other.postKind == this.postKind &&
          other.openHouseDate == this.openHouseDate &&
          other.openHouseStart == this.openHouseStart &&
          other.openHouseEnd == this.openHouseEnd &&
          other.soldInDays == this.soldInDays &&
          other.brandName == this.brandName &&
          other.brandRole == this.brandRole &&
          other.brandContact == this.brandContact &&
          other.signatureText == this.signatureText &&
          other.portraitUrl == this.portraitUrl &&
          other.portraitScale == this.portraitScale &&
          other.portraitX == this.portraitX &&
          other.portraitY == this.portraitY &&
          other.logoUrl == this.logoUrl &&
          other.logoOnDark == this.logoOnDark &&
          other.editedAt == this.editedAt);
}

class DraftTableCompanion extends UpdateCompanion<DraftRow> {
  final Value<String?> updatedAt;
  final Value<String?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> pending;
  final Value<String?> syncBase;
  final Value<String?> syncIssue;
  final Value<String?> syncIssueReason;
  final Value<String?> syncTheirs;
  final Value<String> id;
  final Value<String> caption;
  final Value<String> channels;
  final Value<String> format;
  final Value<String?> placement;
  final Value<String?> imagePath;
  final Value<Uint8List?> image;
  final Value<String> kind;
  final Value<String?> topic;
  final Value<String?> body;
  final Value<String?> title;
  final Value<String?> contract;
  final Value<String?> city;
  final Value<String?> area;
  final Value<String?> sqm;
  final Value<String?> rooms;
  final Value<String?> baths;
  final Value<String?> price;
  final Value<String?> pricePeriod;
  final Value<String?> energyClass;
  final Value<String?> referenceCode;
  final Value<String?> coverImageUrl;
  final Value<String?> importedSourceUrl;
  final Value<String?> templateId;
  final Value<double?> cropX;
  final Value<double?> cropY;
  final Value<bool?> showPrice;
  final Value<bool?> showFacts;
  final Value<String?> postKind;
  final Value<String?> openHouseDate;
  final Value<String?> openHouseStart;
  final Value<String?> openHouseEnd;
  final Value<String?> soldInDays;
  final Value<String?> brandName;
  final Value<String?> brandRole;
  final Value<String?> brandContact;
  final Value<String?> signatureText;
  final Value<String?> portraitUrl;
  final Value<double?> portraitScale;
  final Value<double?> portraitX;
  final Value<double?> portraitY;
  final Value<String?> logoUrl;
  final Value<bool?> logoOnDark;
  final Value<String?> editedAt;
  final Value<int> rowid;
  const DraftTableCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.pending = const Value.absent(),
    this.syncBase = const Value.absent(),
    this.syncIssue = const Value.absent(),
    this.syncIssueReason = const Value.absent(),
    this.syncTheirs = const Value.absent(),
    this.id = const Value.absent(),
    this.caption = const Value.absent(),
    this.channels = const Value.absent(),
    this.format = const Value.absent(),
    this.placement = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.image = const Value.absent(),
    this.kind = const Value.absent(),
    this.topic = const Value.absent(),
    this.body = const Value.absent(),
    this.title = const Value.absent(),
    this.contract = const Value.absent(),
    this.city = const Value.absent(),
    this.area = const Value.absent(),
    this.sqm = const Value.absent(),
    this.rooms = const Value.absent(),
    this.baths = const Value.absent(),
    this.price = const Value.absent(),
    this.pricePeriod = const Value.absent(),
    this.energyClass = const Value.absent(),
    this.referenceCode = const Value.absent(),
    this.coverImageUrl = const Value.absent(),
    this.importedSourceUrl = const Value.absent(),
    this.templateId = const Value.absent(),
    this.cropX = const Value.absent(),
    this.cropY = const Value.absent(),
    this.showPrice = const Value.absent(),
    this.showFacts = const Value.absent(),
    this.postKind = const Value.absent(),
    this.openHouseDate = const Value.absent(),
    this.openHouseStart = const Value.absent(),
    this.openHouseEnd = const Value.absent(),
    this.soldInDays = const Value.absent(),
    this.brandName = const Value.absent(),
    this.brandRole = const Value.absent(),
    this.brandContact = const Value.absent(),
    this.signatureText = const Value.absent(),
    this.portraitUrl = const Value.absent(),
    this.portraitScale = const Value.absent(),
    this.portraitX = const Value.absent(),
    this.portraitY = const Value.absent(),
    this.logoUrl = const Value.absent(),
    this.logoOnDark = const Value.absent(),
    this.editedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DraftTableCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.pending = const Value.absent(),
    this.syncBase = const Value.absent(),
    this.syncIssue = const Value.absent(),
    this.syncIssueReason = const Value.absent(),
    this.syncTheirs = const Value.absent(),
    required String id,
    required String caption,
    this.channels = const Value.absent(),
    required String format,
    this.placement = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.image = const Value.absent(),
    this.kind = const Value.absent(),
    this.topic = const Value.absent(),
    this.body = const Value.absent(),
    this.title = const Value.absent(),
    this.contract = const Value.absent(),
    this.city = const Value.absent(),
    this.area = const Value.absent(),
    this.sqm = const Value.absent(),
    this.rooms = const Value.absent(),
    this.baths = const Value.absent(),
    this.price = const Value.absent(),
    this.pricePeriod = const Value.absent(),
    this.energyClass = const Value.absent(),
    this.referenceCode = const Value.absent(),
    this.coverImageUrl = const Value.absent(),
    this.importedSourceUrl = const Value.absent(),
    this.templateId = const Value.absent(),
    this.cropX = const Value.absent(),
    this.cropY = const Value.absent(),
    this.showPrice = const Value.absent(),
    this.showFacts = const Value.absent(),
    this.postKind = const Value.absent(),
    this.openHouseDate = const Value.absent(),
    this.openHouseStart = const Value.absent(),
    this.openHouseEnd = const Value.absent(),
    this.soldInDays = const Value.absent(),
    this.brandName = const Value.absent(),
    this.brandRole = const Value.absent(),
    this.brandContact = const Value.absent(),
    this.signatureText = const Value.absent(),
    this.portraitUrl = const Value.absent(),
    this.portraitScale = const Value.absent(),
    this.portraitX = const Value.absent(),
    this.portraitY = const Value.absent(),
    this.logoUrl = const Value.absent(),
    this.logoOnDark = const Value.absent(),
    this.editedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       caption = Value(caption),
       format = Value(format);
  static Insertable<DraftRow> custom({
    Expression<String>? updatedAt,
    Expression<String>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? pending,
    Expression<String>? syncBase,
    Expression<String>? syncIssue,
    Expression<String>? syncIssueReason,
    Expression<String>? syncTheirs,
    Expression<String>? id,
    Expression<String>? caption,
    Expression<String>? channels,
    Expression<String>? format,
    Expression<String>? placement,
    Expression<String>? imagePath,
    Expression<Uint8List>? image,
    Expression<String>? kind,
    Expression<String>? topic,
    Expression<String>? body,
    Expression<String>? title,
    Expression<String>? contract,
    Expression<String>? city,
    Expression<String>? area,
    Expression<String>? sqm,
    Expression<String>? rooms,
    Expression<String>? baths,
    Expression<String>? price,
    Expression<String>? pricePeriod,
    Expression<String>? energyClass,
    Expression<String>? referenceCode,
    Expression<String>? coverImageUrl,
    Expression<String>? importedSourceUrl,
    Expression<String>? templateId,
    Expression<double>? cropX,
    Expression<double>? cropY,
    Expression<bool>? showPrice,
    Expression<bool>? showFacts,
    Expression<String>? postKind,
    Expression<String>? openHouseDate,
    Expression<String>? openHouseStart,
    Expression<String>? openHouseEnd,
    Expression<String>? soldInDays,
    Expression<String>? brandName,
    Expression<String>? brandRole,
    Expression<String>? brandContact,
    Expression<String>? signatureText,
    Expression<String>? portraitUrl,
    Expression<double>? portraitScale,
    Expression<double>? portraitX,
    Expression<double>? portraitY,
    Expression<String>? logoUrl,
    Expression<bool>? logoOnDark,
    Expression<String>? editedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (pending != null) 'pending': pending,
      if (syncBase != null) 'sync_base': syncBase,
      if (syncIssue != null) 'sync_issue': syncIssue,
      if (syncIssueReason != null) 'sync_issue_reason': syncIssueReason,
      if (syncTheirs != null) 'sync_theirs': syncTheirs,
      if (id != null) 'id': id,
      if (caption != null) 'caption': caption,
      if (channels != null) 'channels': channels,
      if (format != null) 'format': format,
      if (placement != null) 'placement': placement,
      if (imagePath != null) 'image_path': imagePath,
      if (image != null) 'image': image,
      if (kind != null) 'kind': kind,
      if (topic != null) 'topic': topic,
      if (body != null) 'body': body,
      if (title != null) 'title': title,
      if (contract != null) 'contract': contract,
      if (city != null) 'city': city,
      if (area != null) 'area': area,
      if (sqm != null) 'sqm': sqm,
      if (rooms != null) 'rooms': rooms,
      if (baths != null) 'baths': baths,
      if (price != null) 'price': price,
      if (pricePeriod != null) 'price_period': pricePeriod,
      if (energyClass != null) 'energy_class': energyClass,
      if (referenceCode != null) 'reference_code': referenceCode,
      if (coverImageUrl != null) 'cover_image_url': coverImageUrl,
      if (importedSourceUrl != null) 'imported_source_url': importedSourceUrl,
      if (templateId != null) 'template_id': templateId,
      if (cropX != null) 'crop_x': cropX,
      if (cropY != null) 'crop_y': cropY,
      if (showPrice != null) 'show_price': showPrice,
      if (showFacts != null) 'show_facts': showFacts,
      if (postKind != null) 'post_kind': postKind,
      if (openHouseDate != null) 'open_house_date': openHouseDate,
      if (openHouseStart != null) 'open_house_start': openHouseStart,
      if (openHouseEnd != null) 'open_house_end': openHouseEnd,
      if (soldInDays != null) 'sold_in_days': soldInDays,
      if (brandName != null) 'brand_name': brandName,
      if (brandRole != null) 'brand_role': brandRole,
      if (brandContact != null) 'brand_contact': brandContact,
      if (signatureText != null) 'signature_text': signatureText,
      if (portraitUrl != null) 'portrait_url': portraitUrl,
      if (portraitScale != null) 'portrait_scale': portraitScale,
      if (portraitX != null) 'portrait_x': portraitX,
      if (portraitY != null) 'portrait_y': portraitY,
      if (logoUrl != null) 'logo_url': logoUrl,
      if (logoOnDark != null) 'logo_on_dark': logoOnDark,
      if (editedAt != null) 'edited_at': editedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DraftTableCompanion copyWith({
    Value<String?>? updatedAt,
    Value<String?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? pending,
    Value<String?>? syncBase,
    Value<String?>? syncIssue,
    Value<String?>? syncIssueReason,
    Value<String?>? syncTheirs,
    Value<String>? id,
    Value<String>? caption,
    Value<String>? channels,
    Value<String>? format,
    Value<String?>? placement,
    Value<String?>? imagePath,
    Value<Uint8List?>? image,
    Value<String>? kind,
    Value<String?>? topic,
    Value<String?>? body,
    Value<String?>? title,
    Value<String?>? contract,
    Value<String?>? city,
    Value<String?>? area,
    Value<String?>? sqm,
    Value<String?>? rooms,
    Value<String?>? baths,
    Value<String?>? price,
    Value<String?>? pricePeriod,
    Value<String?>? energyClass,
    Value<String?>? referenceCode,
    Value<String?>? coverImageUrl,
    Value<String?>? importedSourceUrl,
    Value<String?>? templateId,
    Value<double?>? cropX,
    Value<double?>? cropY,
    Value<bool?>? showPrice,
    Value<bool?>? showFacts,
    Value<String?>? postKind,
    Value<String?>? openHouseDate,
    Value<String?>? openHouseStart,
    Value<String?>? openHouseEnd,
    Value<String?>? soldInDays,
    Value<String?>? brandName,
    Value<String?>? brandRole,
    Value<String?>? brandContact,
    Value<String?>? signatureText,
    Value<String?>? portraitUrl,
    Value<double?>? portraitScale,
    Value<double?>? portraitX,
    Value<double?>? portraitY,
    Value<String?>? logoUrl,
    Value<bool?>? logoOnDark,
    Value<String?>? editedAt,
    Value<int>? rowid,
  }) {
    return DraftTableCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      pending: pending ?? this.pending,
      syncBase: syncBase ?? this.syncBase,
      syncIssue: syncIssue ?? this.syncIssue,
      syncIssueReason: syncIssueReason ?? this.syncIssueReason,
      syncTheirs: syncTheirs ?? this.syncTheirs,
      id: id ?? this.id,
      caption: caption ?? this.caption,
      channels: channels ?? this.channels,
      format: format ?? this.format,
      placement: placement ?? this.placement,
      imagePath: imagePath ?? this.imagePath,
      image: image ?? this.image,
      kind: kind ?? this.kind,
      topic: topic ?? this.topic,
      body: body ?? this.body,
      title: title ?? this.title,
      contract: contract ?? this.contract,
      city: city ?? this.city,
      area: area ?? this.area,
      sqm: sqm ?? this.sqm,
      rooms: rooms ?? this.rooms,
      baths: baths ?? this.baths,
      price: price ?? this.price,
      pricePeriod: pricePeriod ?? this.pricePeriod,
      energyClass: energyClass ?? this.energyClass,
      referenceCode: referenceCode ?? this.referenceCode,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      importedSourceUrl: importedSourceUrl ?? this.importedSourceUrl,
      templateId: templateId ?? this.templateId,
      cropX: cropX ?? this.cropX,
      cropY: cropY ?? this.cropY,
      showPrice: showPrice ?? this.showPrice,
      showFacts: showFacts ?? this.showFacts,
      postKind: postKind ?? this.postKind,
      openHouseDate: openHouseDate ?? this.openHouseDate,
      openHouseStart: openHouseStart ?? this.openHouseStart,
      openHouseEnd: openHouseEnd ?? this.openHouseEnd,
      soldInDays: soldInDays ?? this.soldInDays,
      brandName: brandName ?? this.brandName,
      brandRole: brandRole ?? this.brandRole,
      brandContact: brandContact ?? this.brandContact,
      signatureText: signatureText ?? this.signatureText,
      portraitUrl: portraitUrl ?? this.portraitUrl,
      portraitScale: portraitScale ?? this.portraitScale,
      portraitX: portraitX ?? this.portraitX,
      portraitY: portraitY ?? this.portraitY,
      logoUrl: logoUrl ?? this.logoUrl,
      logoOnDark: logoOnDark ?? this.logoOnDark,
      editedAt: editedAt ?? this.editedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (syncBase.present) {
      map['sync_base'] = Variable<String>(syncBase.value);
    }
    if (syncIssue.present) {
      map['sync_issue'] = Variable<String>(syncIssue.value);
    }
    if (syncIssueReason.present) {
      map['sync_issue_reason'] = Variable<String>(syncIssueReason.value);
    }
    if (syncTheirs.present) {
      map['sync_theirs'] = Variable<String>(syncTheirs.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (channels.present) {
      map['channels'] = Variable<String>(channels.value);
    }
    if (format.present) {
      map['format'] = Variable<String>(format.value);
    }
    if (placement.present) {
      map['placement'] = Variable<String>(placement.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (image.present) {
      map['image'] = Variable<Uint8List>(image.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (topic.present) {
      map['topic'] = Variable<String>(topic.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (contract.present) {
      map['contract'] = Variable<String>(contract.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (area.present) {
      map['area'] = Variable<String>(area.value);
    }
    if (sqm.present) {
      map['sqm'] = Variable<String>(sqm.value);
    }
    if (rooms.present) {
      map['rooms'] = Variable<String>(rooms.value);
    }
    if (baths.present) {
      map['baths'] = Variable<String>(baths.value);
    }
    if (price.present) {
      map['price'] = Variable<String>(price.value);
    }
    if (pricePeriod.present) {
      map['price_period'] = Variable<String>(pricePeriod.value);
    }
    if (energyClass.present) {
      map['energy_class'] = Variable<String>(energyClass.value);
    }
    if (referenceCode.present) {
      map['reference_code'] = Variable<String>(referenceCode.value);
    }
    if (coverImageUrl.present) {
      map['cover_image_url'] = Variable<String>(coverImageUrl.value);
    }
    if (importedSourceUrl.present) {
      map['imported_source_url'] = Variable<String>(importedSourceUrl.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (cropX.present) {
      map['crop_x'] = Variable<double>(cropX.value);
    }
    if (cropY.present) {
      map['crop_y'] = Variable<double>(cropY.value);
    }
    if (showPrice.present) {
      map['show_price'] = Variable<bool>(showPrice.value);
    }
    if (showFacts.present) {
      map['show_facts'] = Variable<bool>(showFacts.value);
    }
    if (postKind.present) {
      map['post_kind'] = Variable<String>(postKind.value);
    }
    if (openHouseDate.present) {
      map['open_house_date'] = Variable<String>(openHouseDate.value);
    }
    if (openHouseStart.present) {
      map['open_house_start'] = Variable<String>(openHouseStart.value);
    }
    if (openHouseEnd.present) {
      map['open_house_end'] = Variable<String>(openHouseEnd.value);
    }
    if (soldInDays.present) {
      map['sold_in_days'] = Variable<String>(soldInDays.value);
    }
    if (brandName.present) {
      map['brand_name'] = Variable<String>(brandName.value);
    }
    if (brandRole.present) {
      map['brand_role'] = Variable<String>(brandRole.value);
    }
    if (brandContact.present) {
      map['brand_contact'] = Variable<String>(brandContact.value);
    }
    if (signatureText.present) {
      map['signature_text'] = Variable<String>(signatureText.value);
    }
    if (portraitUrl.present) {
      map['portrait_url'] = Variable<String>(portraitUrl.value);
    }
    if (portraitScale.present) {
      map['portrait_scale'] = Variable<double>(portraitScale.value);
    }
    if (portraitX.present) {
      map['portrait_x'] = Variable<double>(portraitX.value);
    }
    if (portraitY.present) {
      map['portrait_y'] = Variable<double>(portraitY.value);
    }
    if (logoUrl.present) {
      map['logo_url'] = Variable<String>(logoUrl.value);
    }
    if (logoOnDark.present) {
      map['logo_on_dark'] = Variable<bool>(logoOnDark.value);
    }
    if (editedAt.present) {
      map['edited_at'] = Variable<String>(editedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DraftTableCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('pending: $pending, ')
          ..write('syncBase: $syncBase, ')
          ..write('syncIssue: $syncIssue, ')
          ..write('syncIssueReason: $syncIssueReason, ')
          ..write('syncTheirs: $syncTheirs, ')
          ..write('id: $id, ')
          ..write('caption: $caption, ')
          ..write('channels: $channels, ')
          ..write('format: $format, ')
          ..write('placement: $placement, ')
          ..write('imagePath: $imagePath, ')
          ..write('image: $image, ')
          ..write('kind: $kind, ')
          ..write('topic: $topic, ')
          ..write('body: $body, ')
          ..write('title: $title, ')
          ..write('contract: $contract, ')
          ..write('city: $city, ')
          ..write('area: $area, ')
          ..write('sqm: $sqm, ')
          ..write('rooms: $rooms, ')
          ..write('baths: $baths, ')
          ..write('price: $price, ')
          ..write('pricePeriod: $pricePeriod, ')
          ..write('energyClass: $energyClass, ')
          ..write('referenceCode: $referenceCode, ')
          ..write('coverImageUrl: $coverImageUrl, ')
          ..write('importedSourceUrl: $importedSourceUrl, ')
          ..write('templateId: $templateId, ')
          ..write('cropX: $cropX, ')
          ..write('cropY: $cropY, ')
          ..write('showPrice: $showPrice, ')
          ..write('showFacts: $showFacts, ')
          ..write('postKind: $postKind, ')
          ..write('openHouseDate: $openHouseDate, ')
          ..write('openHouseStart: $openHouseStart, ')
          ..write('openHouseEnd: $openHouseEnd, ')
          ..write('soldInDays: $soldInDays, ')
          ..write('brandName: $brandName, ')
          ..write('brandRole: $brandRole, ')
          ..write('brandContact: $brandContact, ')
          ..write('signatureText: $signatureText, ')
          ..write('portraitUrl: $portraitUrl, ')
          ..write('portraitScale: $portraitScale, ')
          ..write('portraitX: $portraitX, ')
          ..write('portraitY: $portraitY, ')
          ..write('logoUrl: $logoUrl, ')
          ..write('logoOnDark: $logoOnDark, ')
          ..write('editedAt: $editedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SignatureTableTable extends SignatureTable
    with TableInfo<$SignatureTableTable, SignatureRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SignatureTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncBaseMeta = const VerificationMeta(
    'syncBase',
  );
  @override
  late final GeneratedColumn<String> syncBase = GeneratedColumn<String>(
    'sync_base',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncIssueMeta = const VerificationMeta(
    'syncIssue',
  );
  @override
  late final GeneratedColumn<String> syncIssue = GeneratedColumn<String>(
    'sync_issue',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncIssueReasonMeta = const VerificationMeta(
    'syncIssueReason',
  );
  @override
  late final GeneratedColumn<String> syncIssueReason = GeneratedColumn<String>(
    'sync_issue_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncTheirsMeta = const VerificationMeta(
    'syncTheirs',
  );
  @override
  late final GeneratedColumn<String> syncTheirs = GeneratedColumn<String>(
    'sync_theirs',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactMeta = const VerificationMeta(
    'contact',
  );
  @override
  late final GeneratedColumn<String> contact = GeneratedColumn<String>(
    'contact',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _signatureTextMeta = const VerificationMeta(
    'signatureText',
  );
  @override
  late final GeneratedColumn<String> signatureText = GeneratedColumn<String>(
    'signature_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portraitRefMeta = const VerificationMeta(
    'portraitRef',
  );
  @override
  late final GeneratedColumn<String> portraitRef = GeneratedColumn<String>(
    'portrait_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portraitScaleMeta = const VerificationMeta(
    'portraitScale',
  );
  @override
  late final GeneratedColumn<double> portraitScale = GeneratedColumn<double>(
    'portrait_scale',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portraitXMeta = const VerificationMeta(
    'portraitX',
  );
  @override
  late final GeneratedColumn<double> portraitX = GeneratedColumn<double>(
    'portrait_x',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portraitYMeta = const VerificationMeta(
    'portraitY',
  );
  @override
  late final GeneratedColumn<double> portraitY = GeneratedColumn<double>(
    'portrait_y',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoRefMeta = const VerificationMeta(
    'logoRef',
  );
  @override
  late final GeneratedColumn<String> logoRef = GeneratedColumn<String>(
    'logo_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoDarkRefMeta = const VerificationMeta(
    'logoDarkRef',
  );
  @override
  late final GeneratedColumn<String> logoDarkRef = GeneratedColumn<String>(
    'logo_dark_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoOnDarkMeta = const VerificationMeta(
    'logoOnDark',
  );
  @override
  late final GeneratedColumn<bool> logoOnDark = GeneratedColumn<bool>(
    'logo_on_dark',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("logo_on_dark" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    pending,
    syncBase,
    syncIssue,
    syncIssueReason,
    syncTheirs,
    id,
    kind,
    name,
    role,
    contact,
    signatureText,
    portraitRef,
    portraitScale,
    portraitX,
    portraitY,
    logoRef,
    logoDarkRef,
    logoOnDark,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'signature_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SignatureRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    }
    if (data.containsKey('sync_base')) {
      context.handle(
        _syncBaseMeta,
        syncBase.isAcceptableOrUnknown(data['sync_base']!, _syncBaseMeta),
      );
    }
    if (data.containsKey('sync_issue')) {
      context.handle(
        _syncIssueMeta,
        syncIssue.isAcceptableOrUnknown(data['sync_issue']!, _syncIssueMeta),
      );
    }
    if (data.containsKey('sync_issue_reason')) {
      context.handle(
        _syncIssueReasonMeta,
        syncIssueReason.isAcceptableOrUnknown(
          data['sync_issue_reason']!,
          _syncIssueReasonMeta,
        ),
      );
    }
    if (data.containsKey('sync_theirs')) {
      context.handle(
        _syncTheirsMeta,
        syncTheirs.isAcceptableOrUnknown(data['sync_theirs']!, _syncTheirsMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('contact')) {
      context.handle(
        _contactMeta,
        contact.isAcceptableOrUnknown(data['contact']!, _contactMeta),
      );
    }
    if (data.containsKey('signature_text')) {
      context.handle(
        _signatureTextMeta,
        signatureText.isAcceptableOrUnknown(
          data['signature_text']!,
          _signatureTextMeta,
        ),
      );
    }
    if (data.containsKey('portrait_ref')) {
      context.handle(
        _portraitRefMeta,
        portraitRef.isAcceptableOrUnknown(
          data['portrait_ref']!,
          _portraitRefMeta,
        ),
      );
    }
    if (data.containsKey('portrait_scale')) {
      context.handle(
        _portraitScaleMeta,
        portraitScale.isAcceptableOrUnknown(
          data['portrait_scale']!,
          _portraitScaleMeta,
        ),
      );
    }
    if (data.containsKey('portrait_x')) {
      context.handle(
        _portraitXMeta,
        portraitX.isAcceptableOrUnknown(data['portrait_x']!, _portraitXMeta),
      );
    }
    if (data.containsKey('portrait_y')) {
      context.handle(
        _portraitYMeta,
        portraitY.isAcceptableOrUnknown(data['portrait_y']!, _portraitYMeta),
      );
    }
    if (data.containsKey('logo_ref')) {
      context.handle(
        _logoRefMeta,
        logoRef.isAcceptableOrUnknown(data['logo_ref']!, _logoRefMeta),
      );
    }
    if (data.containsKey('logo_dark_ref')) {
      context.handle(
        _logoDarkRefMeta,
        logoDarkRef.isAcceptableOrUnknown(
          data['logo_dark_ref']!,
          _logoDarkRefMeta,
        ),
      );
    }
    if (data.containsKey('logo_on_dark')) {
      context.handle(
        _logoOnDarkMeta,
        logoOnDark.isAcceptableOrUnknown(
          data['logo_on_dark']!,
          _logoOnDarkMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SignatureRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SignatureRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
      syncBase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_base'],
      ),
      syncIssue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_issue'],
      ),
      syncIssueReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_issue_reason'],
      ),
      syncTheirs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_theirs'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      ),
      contact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact'],
      ),
      signatureText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_text'],
      ),
      portraitRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portrait_ref'],
      ),
      portraitScale: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}portrait_scale'],
      ),
      portraitX: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}portrait_x'],
      ),
      portraitY: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}portrait_y'],
      ),
      logoRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_ref'],
      ),
      logoDarkRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_dark_ref'],
      ),
      logoOnDark: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}logo_on_dark'],
      ),
    );
  }

  @override
  $SignatureTableTable createAlias(String alias) {
    return $SignatureTableTable(attachedDatabase, alias);
  }
}

class SignatureRow extends DataClass implements Insertable<SignatureRow> {
  final String? updatedAt;
  final String? updatedBy;
  final String? deletedAt;
  final bool pending;
  final String? syncBase;
  final String? syncIssue;
  final String? syncIssueReason;
  final String? syncTheirs;
  final String id;

  /// `property` (Studio Grafiche) o `topic` (Contenuti social).
  final String kind;
  final String? name;
  final String? role;
  final String? contact;
  final String? signatureText;

  /// Come sul server: `demo:…`, il percorso nello Storage, oppure (finché non
  /// è caricato) il riferimento sul dispositivo.
  final String? portraitRef;
  final double? portraitScale;
  final double? portraitX;
  final double? portraitY;
  final String? logoRef;
  final String? logoDarkRef;
  final bool? logoOnDark;
  const SignatureRow({
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    required this.pending,
    this.syncBase,
    this.syncIssue,
    this.syncIssueReason,
    this.syncTheirs,
    required this.id,
    required this.kind,
    this.name,
    this.role,
    this.contact,
    this.signatureText,
    this.portraitRef,
    this.portraitScale,
    this.portraitX,
    this.portraitY,
    this.logoRef,
    this.logoDarkRef,
    this.logoOnDark,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['pending'] = Variable<bool>(pending);
    if (!nullToAbsent || syncBase != null) {
      map['sync_base'] = Variable<String>(syncBase);
    }
    if (!nullToAbsent || syncIssue != null) {
      map['sync_issue'] = Variable<String>(syncIssue);
    }
    if (!nullToAbsent || syncIssueReason != null) {
      map['sync_issue_reason'] = Variable<String>(syncIssueReason);
    }
    if (!nullToAbsent || syncTheirs != null) {
      map['sync_theirs'] = Variable<String>(syncTheirs);
    }
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || role != null) {
      map['role'] = Variable<String>(role);
    }
    if (!nullToAbsent || contact != null) {
      map['contact'] = Variable<String>(contact);
    }
    if (!nullToAbsent || signatureText != null) {
      map['signature_text'] = Variable<String>(signatureText);
    }
    if (!nullToAbsent || portraitRef != null) {
      map['portrait_ref'] = Variable<String>(portraitRef);
    }
    if (!nullToAbsent || portraitScale != null) {
      map['portrait_scale'] = Variable<double>(portraitScale);
    }
    if (!nullToAbsent || portraitX != null) {
      map['portrait_x'] = Variable<double>(portraitX);
    }
    if (!nullToAbsent || portraitY != null) {
      map['portrait_y'] = Variable<double>(portraitY);
    }
    if (!nullToAbsent || logoRef != null) {
      map['logo_ref'] = Variable<String>(logoRef);
    }
    if (!nullToAbsent || logoDarkRef != null) {
      map['logo_dark_ref'] = Variable<String>(logoDarkRef);
    }
    if (!nullToAbsent || logoOnDark != null) {
      map['logo_on_dark'] = Variable<bool>(logoOnDark);
    }
    return map;
  }

  SignatureTableCompanion toCompanion(bool nullToAbsent) {
    return SignatureTableCompanion(
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      pending: Value(pending),
      syncBase: syncBase == null && nullToAbsent
          ? const Value.absent()
          : Value(syncBase),
      syncIssue: syncIssue == null && nullToAbsent
          ? const Value.absent()
          : Value(syncIssue),
      syncIssueReason: syncIssueReason == null && nullToAbsent
          ? const Value.absent()
          : Value(syncIssueReason),
      syncTheirs: syncTheirs == null && nullToAbsent
          ? const Value.absent()
          : Value(syncTheirs),
      id: Value(id),
      kind: Value(kind),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      role: role == null && nullToAbsent ? const Value.absent() : Value(role),
      contact: contact == null && nullToAbsent
          ? const Value.absent()
          : Value(contact),
      signatureText: signatureText == null && nullToAbsent
          ? const Value.absent()
          : Value(signatureText),
      portraitRef: portraitRef == null && nullToAbsent
          ? const Value.absent()
          : Value(portraitRef),
      portraitScale: portraitScale == null && nullToAbsent
          ? const Value.absent()
          : Value(portraitScale),
      portraitX: portraitX == null && nullToAbsent
          ? const Value.absent()
          : Value(portraitX),
      portraitY: portraitY == null && nullToAbsent
          ? const Value.absent()
          : Value(portraitY),
      logoRef: logoRef == null && nullToAbsent
          ? const Value.absent()
          : Value(logoRef),
      logoDarkRef: logoDarkRef == null && nullToAbsent
          ? const Value.absent()
          : Value(logoDarkRef),
      logoOnDark: logoOnDark == null && nullToAbsent
          ? const Value.absent()
          : Value(logoOnDark),
    );
  }

  factory SignatureRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SignatureRow(
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      pending: serializer.fromJson<bool>(json['pending']),
      syncBase: serializer.fromJson<String?>(json['syncBase']),
      syncIssue: serializer.fromJson<String?>(json['syncIssue']),
      syncIssueReason: serializer.fromJson<String?>(json['syncIssueReason']),
      syncTheirs: serializer.fromJson<String?>(json['syncTheirs']),
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      name: serializer.fromJson<String?>(json['name']),
      role: serializer.fromJson<String?>(json['role']),
      contact: serializer.fromJson<String?>(json['contact']),
      signatureText: serializer.fromJson<String?>(json['signatureText']),
      portraitRef: serializer.fromJson<String?>(json['portraitRef']),
      portraitScale: serializer.fromJson<double?>(json['portraitScale']),
      portraitX: serializer.fromJson<double?>(json['portraitX']),
      portraitY: serializer.fromJson<double?>(json['portraitY']),
      logoRef: serializer.fromJson<String?>(json['logoRef']),
      logoDarkRef: serializer.fromJson<String?>(json['logoDarkRef']),
      logoOnDark: serializer.fromJson<bool?>(json['logoOnDark']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'pending': serializer.toJson<bool>(pending),
      'syncBase': serializer.toJson<String?>(syncBase),
      'syncIssue': serializer.toJson<String?>(syncIssue),
      'syncIssueReason': serializer.toJson<String?>(syncIssueReason),
      'syncTheirs': serializer.toJson<String?>(syncTheirs),
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'name': serializer.toJson<String?>(name),
      'role': serializer.toJson<String?>(role),
      'contact': serializer.toJson<String?>(contact),
      'signatureText': serializer.toJson<String?>(signatureText),
      'portraitRef': serializer.toJson<String?>(portraitRef),
      'portraitScale': serializer.toJson<double?>(portraitScale),
      'portraitX': serializer.toJson<double?>(portraitX),
      'portraitY': serializer.toJson<double?>(portraitY),
      'logoRef': serializer.toJson<String?>(logoRef),
      'logoDarkRef': serializer.toJson<String?>(logoDarkRef),
      'logoOnDark': serializer.toJson<bool?>(logoOnDark),
    };
  }

  SignatureRow copyWith({
    Value<String?> updatedAt = const Value.absent(),
    Value<String?> updatedBy = const Value.absent(),
    Value<String?> deletedAt = const Value.absent(),
    bool? pending,
    Value<String?> syncBase = const Value.absent(),
    Value<String?> syncIssue = const Value.absent(),
    Value<String?> syncIssueReason = const Value.absent(),
    Value<String?> syncTheirs = const Value.absent(),
    String? id,
    String? kind,
    Value<String?> name = const Value.absent(),
    Value<String?> role = const Value.absent(),
    Value<String?> contact = const Value.absent(),
    Value<String?> signatureText = const Value.absent(),
    Value<String?> portraitRef = const Value.absent(),
    Value<double?> portraitScale = const Value.absent(),
    Value<double?> portraitX = const Value.absent(),
    Value<double?> portraitY = const Value.absent(),
    Value<String?> logoRef = const Value.absent(),
    Value<String?> logoDarkRef = const Value.absent(),
    Value<bool?> logoOnDark = const Value.absent(),
  }) => SignatureRow(
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    pending: pending ?? this.pending,
    syncBase: syncBase.present ? syncBase.value : this.syncBase,
    syncIssue: syncIssue.present ? syncIssue.value : this.syncIssue,
    syncIssueReason: syncIssueReason.present
        ? syncIssueReason.value
        : this.syncIssueReason,
    syncTheirs: syncTheirs.present ? syncTheirs.value : this.syncTheirs,
    id: id ?? this.id,
    kind: kind ?? this.kind,
    name: name.present ? name.value : this.name,
    role: role.present ? role.value : this.role,
    contact: contact.present ? contact.value : this.contact,
    signatureText: signatureText.present
        ? signatureText.value
        : this.signatureText,
    portraitRef: portraitRef.present ? portraitRef.value : this.portraitRef,
    portraitScale: portraitScale.present
        ? portraitScale.value
        : this.portraitScale,
    portraitX: portraitX.present ? portraitX.value : this.portraitX,
    portraitY: portraitY.present ? portraitY.value : this.portraitY,
    logoRef: logoRef.present ? logoRef.value : this.logoRef,
    logoDarkRef: logoDarkRef.present ? logoDarkRef.value : this.logoDarkRef,
    logoOnDark: logoOnDark.present ? logoOnDark.value : this.logoOnDark,
  );
  SignatureRow copyWithCompanion(SignatureTableCompanion data) {
    return SignatureRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      pending: data.pending.present ? data.pending.value : this.pending,
      syncBase: data.syncBase.present ? data.syncBase.value : this.syncBase,
      syncIssue: data.syncIssue.present ? data.syncIssue.value : this.syncIssue,
      syncIssueReason: data.syncIssueReason.present
          ? data.syncIssueReason.value
          : this.syncIssueReason,
      syncTheirs: data.syncTheirs.present
          ? data.syncTheirs.value
          : this.syncTheirs,
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      name: data.name.present ? data.name.value : this.name,
      role: data.role.present ? data.role.value : this.role,
      contact: data.contact.present ? data.contact.value : this.contact,
      signatureText: data.signatureText.present
          ? data.signatureText.value
          : this.signatureText,
      portraitRef: data.portraitRef.present
          ? data.portraitRef.value
          : this.portraitRef,
      portraitScale: data.portraitScale.present
          ? data.portraitScale.value
          : this.portraitScale,
      portraitX: data.portraitX.present ? data.portraitX.value : this.portraitX,
      portraitY: data.portraitY.present ? data.portraitY.value : this.portraitY,
      logoRef: data.logoRef.present ? data.logoRef.value : this.logoRef,
      logoDarkRef: data.logoDarkRef.present
          ? data.logoDarkRef.value
          : this.logoDarkRef,
      logoOnDark: data.logoOnDark.present
          ? data.logoOnDark.value
          : this.logoOnDark,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SignatureRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('pending: $pending, ')
          ..write('syncBase: $syncBase, ')
          ..write('syncIssue: $syncIssue, ')
          ..write('syncIssueReason: $syncIssueReason, ')
          ..write('syncTheirs: $syncTheirs, ')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('contact: $contact, ')
          ..write('signatureText: $signatureText, ')
          ..write('portraitRef: $portraitRef, ')
          ..write('portraitScale: $portraitScale, ')
          ..write('portraitX: $portraitX, ')
          ..write('portraitY: $portraitY, ')
          ..write('logoRef: $logoRef, ')
          ..write('logoDarkRef: $logoDarkRef, ')
          ..write('logoOnDark: $logoOnDark')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    updatedAt,
    updatedBy,
    deletedAt,
    pending,
    syncBase,
    syncIssue,
    syncIssueReason,
    syncTheirs,
    id,
    kind,
    name,
    role,
    contact,
    signatureText,
    portraitRef,
    portraitScale,
    portraitX,
    portraitY,
    logoRef,
    logoDarkRef,
    logoOnDark,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SignatureRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.pending == this.pending &&
          other.syncBase == this.syncBase &&
          other.syncIssue == this.syncIssue &&
          other.syncIssueReason == this.syncIssueReason &&
          other.syncTheirs == this.syncTheirs &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.name == this.name &&
          other.role == this.role &&
          other.contact == this.contact &&
          other.signatureText == this.signatureText &&
          other.portraitRef == this.portraitRef &&
          other.portraitScale == this.portraitScale &&
          other.portraitX == this.portraitX &&
          other.portraitY == this.portraitY &&
          other.logoRef == this.logoRef &&
          other.logoDarkRef == this.logoDarkRef &&
          other.logoOnDark == this.logoOnDark);
}

class SignatureTableCompanion extends UpdateCompanion<SignatureRow> {
  final Value<String?> updatedAt;
  final Value<String?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> pending;
  final Value<String?> syncBase;
  final Value<String?> syncIssue;
  final Value<String?> syncIssueReason;
  final Value<String?> syncTheirs;
  final Value<String> id;
  final Value<String> kind;
  final Value<String?> name;
  final Value<String?> role;
  final Value<String?> contact;
  final Value<String?> signatureText;
  final Value<String?> portraitRef;
  final Value<double?> portraitScale;
  final Value<double?> portraitX;
  final Value<double?> portraitY;
  final Value<String?> logoRef;
  final Value<String?> logoDarkRef;
  final Value<bool?> logoOnDark;
  final Value<int> rowid;
  const SignatureTableCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.pending = const Value.absent(),
    this.syncBase = const Value.absent(),
    this.syncIssue = const Value.absent(),
    this.syncIssueReason = const Value.absent(),
    this.syncTheirs = const Value.absent(),
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.name = const Value.absent(),
    this.role = const Value.absent(),
    this.contact = const Value.absent(),
    this.signatureText = const Value.absent(),
    this.portraitRef = const Value.absent(),
    this.portraitScale = const Value.absent(),
    this.portraitX = const Value.absent(),
    this.portraitY = const Value.absent(),
    this.logoRef = const Value.absent(),
    this.logoDarkRef = const Value.absent(),
    this.logoOnDark = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SignatureTableCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.pending = const Value.absent(),
    this.syncBase = const Value.absent(),
    this.syncIssue = const Value.absent(),
    this.syncIssueReason = const Value.absent(),
    this.syncTheirs = const Value.absent(),
    required String id,
    required String kind,
    this.name = const Value.absent(),
    this.role = const Value.absent(),
    this.contact = const Value.absent(),
    this.signatureText = const Value.absent(),
    this.portraitRef = const Value.absent(),
    this.portraitScale = const Value.absent(),
    this.portraitX = const Value.absent(),
    this.portraitY = const Value.absent(),
    this.logoRef = const Value.absent(),
    this.logoDarkRef = const Value.absent(),
    this.logoOnDark = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind);
  static Insertable<SignatureRow> custom({
    Expression<String>? updatedAt,
    Expression<String>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? pending,
    Expression<String>? syncBase,
    Expression<String>? syncIssue,
    Expression<String>? syncIssueReason,
    Expression<String>? syncTheirs,
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? name,
    Expression<String>? role,
    Expression<String>? contact,
    Expression<String>? signatureText,
    Expression<String>? portraitRef,
    Expression<double>? portraitScale,
    Expression<double>? portraitX,
    Expression<double>? portraitY,
    Expression<String>? logoRef,
    Expression<String>? logoDarkRef,
    Expression<bool>? logoOnDark,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (pending != null) 'pending': pending,
      if (syncBase != null) 'sync_base': syncBase,
      if (syncIssue != null) 'sync_issue': syncIssue,
      if (syncIssueReason != null) 'sync_issue_reason': syncIssueReason,
      if (syncTheirs != null) 'sync_theirs': syncTheirs,
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (name != null) 'name': name,
      if (role != null) 'role': role,
      if (contact != null) 'contact': contact,
      if (signatureText != null) 'signature_text': signatureText,
      if (portraitRef != null) 'portrait_ref': portraitRef,
      if (portraitScale != null) 'portrait_scale': portraitScale,
      if (portraitX != null) 'portrait_x': portraitX,
      if (portraitY != null) 'portrait_y': portraitY,
      if (logoRef != null) 'logo_ref': logoRef,
      if (logoDarkRef != null) 'logo_dark_ref': logoDarkRef,
      if (logoOnDark != null) 'logo_on_dark': logoOnDark,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SignatureTableCompanion copyWith({
    Value<String?>? updatedAt,
    Value<String?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? pending,
    Value<String?>? syncBase,
    Value<String?>? syncIssue,
    Value<String?>? syncIssueReason,
    Value<String?>? syncTheirs,
    Value<String>? id,
    Value<String>? kind,
    Value<String?>? name,
    Value<String?>? role,
    Value<String?>? contact,
    Value<String?>? signatureText,
    Value<String?>? portraitRef,
    Value<double?>? portraitScale,
    Value<double?>? portraitX,
    Value<double?>? portraitY,
    Value<String?>? logoRef,
    Value<String?>? logoDarkRef,
    Value<bool?>? logoOnDark,
    Value<int>? rowid,
  }) {
    return SignatureTableCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      pending: pending ?? this.pending,
      syncBase: syncBase ?? this.syncBase,
      syncIssue: syncIssue ?? this.syncIssue,
      syncIssueReason: syncIssueReason ?? this.syncIssueReason,
      syncTheirs: syncTheirs ?? this.syncTheirs,
      id: id ?? this.id,
      kind: kind ?? this.kind,
      name: name ?? this.name,
      role: role ?? this.role,
      contact: contact ?? this.contact,
      signatureText: signatureText ?? this.signatureText,
      portraitRef: portraitRef ?? this.portraitRef,
      portraitScale: portraitScale ?? this.portraitScale,
      portraitX: portraitX ?? this.portraitX,
      portraitY: portraitY ?? this.portraitY,
      logoRef: logoRef ?? this.logoRef,
      logoDarkRef: logoDarkRef ?? this.logoDarkRef,
      logoOnDark: logoOnDark ?? this.logoOnDark,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (syncBase.present) {
      map['sync_base'] = Variable<String>(syncBase.value);
    }
    if (syncIssue.present) {
      map['sync_issue'] = Variable<String>(syncIssue.value);
    }
    if (syncIssueReason.present) {
      map['sync_issue_reason'] = Variable<String>(syncIssueReason.value);
    }
    if (syncTheirs.present) {
      map['sync_theirs'] = Variable<String>(syncTheirs.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (contact.present) {
      map['contact'] = Variable<String>(contact.value);
    }
    if (signatureText.present) {
      map['signature_text'] = Variable<String>(signatureText.value);
    }
    if (portraitRef.present) {
      map['portrait_ref'] = Variable<String>(portraitRef.value);
    }
    if (portraitScale.present) {
      map['portrait_scale'] = Variable<double>(portraitScale.value);
    }
    if (portraitX.present) {
      map['portrait_x'] = Variable<double>(portraitX.value);
    }
    if (portraitY.present) {
      map['portrait_y'] = Variable<double>(portraitY.value);
    }
    if (logoRef.present) {
      map['logo_ref'] = Variable<String>(logoRef.value);
    }
    if (logoDarkRef.present) {
      map['logo_dark_ref'] = Variable<String>(logoDarkRef.value);
    }
    if (logoOnDark.present) {
      map['logo_on_dark'] = Variable<bool>(logoOnDark.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SignatureTableCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('pending: $pending, ')
          ..write('syncBase: $syncBase, ')
          ..write('syncIssue: $syncIssue, ')
          ..write('syncIssueReason: $syncIssueReason, ')
          ..write('syncTheirs: $syncTheirs, ')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('contact: $contact, ')
          ..write('signatureText: $signatureText, ')
          ..write('portraitRef: $portraitRef, ')
          ..write('portraitScale: $portraitScale, ')
          ..write('portraitX: $portraitX, ')
          ..write('portraitY: $portraitY, ')
          ..write('logoRef: $logoRef, ')
          ..write('logoDarkRef: $logoDarkRef, ')
          ..write('logoOnDark: $logoOnDark, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfileTableTable extends ProfileTable
    with TableInfo<$ProfileTableTable, ProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfileTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncBaseMeta = const VerificationMeta(
    'syncBase',
  );
  @override
  late final GeneratedColumn<String> syncBase = GeneratedColumn<String>(
    'sync_base',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncIssueMeta = const VerificationMeta(
    'syncIssue',
  );
  @override
  late final GeneratedColumn<String> syncIssue = GeneratedColumn<String>(
    'sync_issue',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncIssueReasonMeta = const VerificationMeta(
    'syncIssueReason',
  );
  @override
  late final GeneratedColumn<String> syncIssueReason = GeneratedColumn<String>(
    'sync_issue_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncTheirsMeta = const VerificationMeta(
    'syncTheirs',
  );
  @override
  late final GeneratedColumn<String> syncTheirs = GeneratedColumn<String>(
    'sync_theirs',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roleTitleMeta = const VerificationMeta(
    'roleTitle',
  );
  @override
  late final GeneratedColumn<String> roleTitle = GeneratedColumn<String>(
    'role_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactLineMeta = const VerificationMeta(
    'contactLine',
  );
  @override
  late final GeneratedColumn<String> contactLine = GeneratedColumn<String>(
    'contact_line',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultOrganizationIdMeta =
      const VerificationMeta('defaultOrganizationId');
  @override
  late final GeneratedColumn<String> defaultOrganizationId =
      GeneratedColumn<String>(
        'default_organization_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _organizationNameMeta = const VerificationMeta(
    'organizationName',
  );
  @override
  late final GeneratedColumn<String> organizationName = GeneratedColumn<String>(
    'organization_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _organizationSlugMeta = const VerificationMeta(
    'organizationSlug',
  );
  @override
  late final GeneratedColumn<String> organizationSlug = GeneratedColumn<String>(
    'organization_slug',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _organizationAccentColorMeta =
      const VerificationMeta('organizationAccentColor');
  @override
  late final GeneratedColumn<String> organizationAccentColor =
      GeneratedColumn<String>(
        'organization_accent_color',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    updatedBy,
    deletedAt,
    pending,
    syncBase,
    syncIssue,
    syncIssueReason,
    syncTheirs,
    id,
    fullName,
    roleTitle,
    phone,
    contactLine,
    defaultOrganizationId,
    organizationName,
    organizationSlug,
    organizationAccentColor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profile_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    }
    if (data.containsKey('sync_base')) {
      context.handle(
        _syncBaseMeta,
        syncBase.isAcceptableOrUnknown(data['sync_base']!, _syncBaseMeta),
      );
    }
    if (data.containsKey('sync_issue')) {
      context.handle(
        _syncIssueMeta,
        syncIssue.isAcceptableOrUnknown(data['sync_issue']!, _syncIssueMeta),
      );
    }
    if (data.containsKey('sync_issue_reason')) {
      context.handle(
        _syncIssueReasonMeta,
        syncIssueReason.isAcceptableOrUnknown(
          data['sync_issue_reason']!,
          _syncIssueReasonMeta,
        ),
      );
    }
    if (data.containsKey('sync_theirs')) {
      context.handle(
        _syncTheirsMeta,
        syncTheirs.isAcceptableOrUnknown(data['sync_theirs']!, _syncTheirsMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    }
    if (data.containsKey('role_title')) {
      context.handle(
        _roleTitleMeta,
        roleTitle.isAcceptableOrUnknown(data['role_title']!, _roleTitleMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('contact_line')) {
      context.handle(
        _contactLineMeta,
        contactLine.isAcceptableOrUnknown(
          data['contact_line']!,
          _contactLineMeta,
        ),
      );
    }
    if (data.containsKey('default_organization_id')) {
      context.handle(
        _defaultOrganizationIdMeta,
        defaultOrganizationId.isAcceptableOrUnknown(
          data['default_organization_id']!,
          _defaultOrganizationIdMeta,
        ),
      );
    }
    if (data.containsKey('organization_name')) {
      context.handle(
        _organizationNameMeta,
        organizationName.isAcceptableOrUnknown(
          data['organization_name']!,
          _organizationNameMeta,
        ),
      );
    }
    if (data.containsKey('organization_slug')) {
      context.handle(
        _organizationSlugMeta,
        organizationSlug.isAcceptableOrUnknown(
          data['organization_slug']!,
          _organizationSlugMeta,
        ),
      );
    }
    if (data.containsKey('organization_accent_color')) {
      context.handle(
        _organizationAccentColorMeta,
        organizationAccentColor.isAcceptableOrUnknown(
          data['organization_accent_color']!,
          _organizationAccentColorMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
      syncBase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_base'],
      ),
      syncIssue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_issue'],
      ),
      syncIssueReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_issue_reason'],
      ),
      syncTheirs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_theirs'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      ),
      roleTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role_title'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      contactLine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_line'],
      ),
      defaultOrganizationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_organization_id'],
      ),
      organizationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}organization_name'],
      ),
      organizationSlug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}organization_slug'],
      ),
      organizationAccentColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}organization_accent_color'],
      ),
    );
  }

  @override
  $ProfileTableTable createAlias(String alias) {
    return $ProfileTableTable(attachedDatabase, alias);
  }
}

class ProfileRow extends DataClass implements Insertable<ProfileRow> {
  final String? updatedAt;
  final String? updatedBy;
  final String? deletedAt;
  final bool pending;
  final String? syncBase;
  final String? syncIssue;
  final String? syncIssueReason;
  final String? syncTheirs;

  /// Coincide con `profiles.user_id`.
  final String id;
  final String? fullName;
  final String? roleTitle;
  final String? phone;
  final String? contactLine;
  final String? defaultOrganizationId;
  final String? organizationName;
  final String? organizationSlug;
  final String? organizationAccentColor;
  const ProfileRow({
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    required this.pending,
    this.syncBase,
    this.syncIssue,
    this.syncIssueReason,
    this.syncTheirs,
    required this.id,
    this.fullName,
    this.roleTitle,
    this.phone,
    this.contactLine,
    this.defaultOrganizationId,
    this.organizationName,
    this.organizationSlug,
    this.organizationAccentColor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['pending'] = Variable<bool>(pending);
    if (!nullToAbsent || syncBase != null) {
      map['sync_base'] = Variable<String>(syncBase);
    }
    if (!nullToAbsent || syncIssue != null) {
      map['sync_issue'] = Variable<String>(syncIssue);
    }
    if (!nullToAbsent || syncIssueReason != null) {
      map['sync_issue_reason'] = Variable<String>(syncIssueReason);
    }
    if (!nullToAbsent || syncTheirs != null) {
      map['sync_theirs'] = Variable<String>(syncTheirs);
    }
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || fullName != null) {
      map['full_name'] = Variable<String>(fullName);
    }
    if (!nullToAbsent || roleTitle != null) {
      map['role_title'] = Variable<String>(roleTitle);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || contactLine != null) {
      map['contact_line'] = Variable<String>(contactLine);
    }
    if (!nullToAbsent || defaultOrganizationId != null) {
      map['default_organization_id'] = Variable<String>(defaultOrganizationId);
    }
    if (!nullToAbsent || organizationName != null) {
      map['organization_name'] = Variable<String>(organizationName);
    }
    if (!nullToAbsent || organizationSlug != null) {
      map['organization_slug'] = Variable<String>(organizationSlug);
    }
    if (!nullToAbsent || organizationAccentColor != null) {
      map['organization_accent_color'] = Variable<String>(
        organizationAccentColor,
      );
    }
    return map;
  }

  ProfileTableCompanion toCompanion(bool nullToAbsent) {
    return ProfileTableCompanion(
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      pending: Value(pending),
      syncBase: syncBase == null && nullToAbsent
          ? const Value.absent()
          : Value(syncBase),
      syncIssue: syncIssue == null && nullToAbsent
          ? const Value.absent()
          : Value(syncIssue),
      syncIssueReason: syncIssueReason == null && nullToAbsent
          ? const Value.absent()
          : Value(syncIssueReason),
      syncTheirs: syncTheirs == null && nullToAbsent
          ? const Value.absent()
          : Value(syncTheirs),
      id: Value(id),
      fullName: fullName == null && nullToAbsent
          ? const Value.absent()
          : Value(fullName),
      roleTitle: roleTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(roleTitle),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      contactLine: contactLine == null && nullToAbsent
          ? const Value.absent()
          : Value(contactLine),
      defaultOrganizationId: defaultOrganizationId == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultOrganizationId),
      organizationName: organizationName == null && nullToAbsent
          ? const Value.absent()
          : Value(organizationName),
      organizationSlug: organizationSlug == null && nullToAbsent
          ? const Value.absent()
          : Value(organizationSlug),
      organizationAccentColor: organizationAccentColor == null && nullToAbsent
          ? const Value.absent()
          : Value(organizationAccentColor),
    );
  }

  factory ProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileRow(
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      pending: serializer.fromJson<bool>(json['pending']),
      syncBase: serializer.fromJson<String?>(json['syncBase']),
      syncIssue: serializer.fromJson<String?>(json['syncIssue']),
      syncIssueReason: serializer.fromJson<String?>(json['syncIssueReason']),
      syncTheirs: serializer.fromJson<String?>(json['syncTheirs']),
      id: serializer.fromJson<String>(json['id']),
      fullName: serializer.fromJson<String?>(json['fullName']),
      roleTitle: serializer.fromJson<String?>(json['roleTitle']),
      phone: serializer.fromJson<String?>(json['phone']),
      contactLine: serializer.fromJson<String?>(json['contactLine']),
      defaultOrganizationId: serializer.fromJson<String?>(
        json['defaultOrganizationId'],
      ),
      organizationName: serializer.fromJson<String?>(json['organizationName']),
      organizationSlug: serializer.fromJson<String?>(json['organizationSlug']),
      organizationAccentColor: serializer.fromJson<String?>(
        json['organizationAccentColor'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'pending': serializer.toJson<bool>(pending),
      'syncBase': serializer.toJson<String?>(syncBase),
      'syncIssue': serializer.toJson<String?>(syncIssue),
      'syncIssueReason': serializer.toJson<String?>(syncIssueReason),
      'syncTheirs': serializer.toJson<String?>(syncTheirs),
      'id': serializer.toJson<String>(id),
      'fullName': serializer.toJson<String?>(fullName),
      'roleTitle': serializer.toJson<String?>(roleTitle),
      'phone': serializer.toJson<String?>(phone),
      'contactLine': serializer.toJson<String?>(contactLine),
      'defaultOrganizationId': serializer.toJson<String?>(
        defaultOrganizationId,
      ),
      'organizationName': serializer.toJson<String?>(organizationName),
      'organizationSlug': serializer.toJson<String?>(organizationSlug),
      'organizationAccentColor': serializer.toJson<String?>(
        organizationAccentColor,
      ),
    };
  }

  ProfileRow copyWith({
    Value<String?> updatedAt = const Value.absent(),
    Value<String?> updatedBy = const Value.absent(),
    Value<String?> deletedAt = const Value.absent(),
    bool? pending,
    Value<String?> syncBase = const Value.absent(),
    Value<String?> syncIssue = const Value.absent(),
    Value<String?> syncIssueReason = const Value.absent(),
    Value<String?> syncTheirs = const Value.absent(),
    String? id,
    Value<String?> fullName = const Value.absent(),
    Value<String?> roleTitle = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> contactLine = const Value.absent(),
    Value<String?> defaultOrganizationId = const Value.absent(),
    Value<String?> organizationName = const Value.absent(),
    Value<String?> organizationSlug = const Value.absent(),
    Value<String?> organizationAccentColor = const Value.absent(),
  }) => ProfileRow(
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    pending: pending ?? this.pending,
    syncBase: syncBase.present ? syncBase.value : this.syncBase,
    syncIssue: syncIssue.present ? syncIssue.value : this.syncIssue,
    syncIssueReason: syncIssueReason.present
        ? syncIssueReason.value
        : this.syncIssueReason,
    syncTheirs: syncTheirs.present ? syncTheirs.value : this.syncTheirs,
    id: id ?? this.id,
    fullName: fullName.present ? fullName.value : this.fullName,
    roleTitle: roleTitle.present ? roleTitle.value : this.roleTitle,
    phone: phone.present ? phone.value : this.phone,
    contactLine: contactLine.present ? contactLine.value : this.contactLine,
    defaultOrganizationId: defaultOrganizationId.present
        ? defaultOrganizationId.value
        : this.defaultOrganizationId,
    organizationName: organizationName.present
        ? organizationName.value
        : this.organizationName,
    organizationSlug: organizationSlug.present
        ? organizationSlug.value
        : this.organizationSlug,
    organizationAccentColor: organizationAccentColor.present
        ? organizationAccentColor.value
        : this.organizationAccentColor,
  );
  ProfileRow copyWithCompanion(ProfileTableCompanion data) {
    return ProfileRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      pending: data.pending.present ? data.pending.value : this.pending,
      syncBase: data.syncBase.present ? data.syncBase.value : this.syncBase,
      syncIssue: data.syncIssue.present ? data.syncIssue.value : this.syncIssue,
      syncIssueReason: data.syncIssueReason.present
          ? data.syncIssueReason.value
          : this.syncIssueReason,
      syncTheirs: data.syncTheirs.present
          ? data.syncTheirs.value
          : this.syncTheirs,
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      roleTitle: data.roleTitle.present ? data.roleTitle.value : this.roleTitle,
      phone: data.phone.present ? data.phone.value : this.phone,
      contactLine: data.contactLine.present
          ? data.contactLine.value
          : this.contactLine,
      defaultOrganizationId: data.defaultOrganizationId.present
          ? data.defaultOrganizationId.value
          : this.defaultOrganizationId,
      organizationName: data.organizationName.present
          ? data.organizationName.value
          : this.organizationName,
      organizationSlug: data.organizationSlug.present
          ? data.organizationSlug.value
          : this.organizationSlug,
      organizationAccentColor: data.organizationAccentColor.present
          ? data.organizationAccentColor.value
          : this.organizationAccentColor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('pending: $pending, ')
          ..write('syncBase: $syncBase, ')
          ..write('syncIssue: $syncIssue, ')
          ..write('syncIssueReason: $syncIssueReason, ')
          ..write('syncTheirs: $syncTheirs, ')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('roleTitle: $roleTitle, ')
          ..write('phone: $phone, ')
          ..write('contactLine: $contactLine, ')
          ..write('defaultOrganizationId: $defaultOrganizationId, ')
          ..write('organizationName: $organizationName, ')
          ..write('organizationSlug: $organizationSlug, ')
          ..write('organizationAccentColor: $organizationAccentColor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    updatedBy,
    deletedAt,
    pending,
    syncBase,
    syncIssue,
    syncIssueReason,
    syncTheirs,
    id,
    fullName,
    roleTitle,
    phone,
    contactLine,
    defaultOrganizationId,
    organizationName,
    organizationSlug,
    organizationAccentColor,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileRow &&
          other.updatedAt == this.updatedAt &&
          other.updatedBy == this.updatedBy &&
          other.deletedAt == this.deletedAt &&
          other.pending == this.pending &&
          other.syncBase == this.syncBase &&
          other.syncIssue == this.syncIssue &&
          other.syncIssueReason == this.syncIssueReason &&
          other.syncTheirs == this.syncTheirs &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.roleTitle == this.roleTitle &&
          other.phone == this.phone &&
          other.contactLine == this.contactLine &&
          other.defaultOrganizationId == this.defaultOrganizationId &&
          other.organizationName == this.organizationName &&
          other.organizationSlug == this.organizationSlug &&
          other.organizationAccentColor == this.organizationAccentColor);
}

class ProfileTableCompanion extends UpdateCompanion<ProfileRow> {
  final Value<String?> updatedAt;
  final Value<String?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> pending;
  final Value<String?> syncBase;
  final Value<String?> syncIssue;
  final Value<String?> syncIssueReason;
  final Value<String?> syncTheirs;
  final Value<String> id;
  final Value<String?> fullName;
  final Value<String?> roleTitle;
  final Value<String?> phone;
  final Value<String?> contactLine;
  final Value<String?> defaultOrganizationId;
  final Value<String?> organizationName;
  final Value<String?> organizationSlug;
  final Value<String?> organizationAccentColor;
  final Value<int> rowid;
  const ProfileTableCompanion({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.pending = const Value.absent(),
    this.syncBase = const Value.absent(),
    this.syncIssue = const Value.absent(),
    this.syncIssueReason = const Value.absent(),
    this.syncTheirs = const Value.absent(),
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.roleTitle = const Value.absent(),
    this.phone = const Value.absent(),
    this.contactLine = const Value.absent(),
    this.defaultOrganizationId = const Value.absent(),
    this.organizationName = const Value.absent(),
    this.organizationSlug = const Value.absent(),
    this.organizationAccentColor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfileTableCompanion.insert({
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.pending = const Value.absent(),
    this.syncBase = const Value.absent(),
    this.syncIssue = const Value.absent(),
    this.syncIssueReason = const Value.absent(),
    this.syncTheirs = const Value.absent(),
    required String id,
    this.fullName = const Value.absent(),
    this.roleTitle = const Value.absent(),
    this.phone = const Value.absent(),
    this.contactLine = const Value.absent(),
    this.defaultOrganizationId = const Value.absent(),
    this.organizationName = const Value.absent(),
    this.organizationSlug = const Value.absent(),
    this.organizationAccentColor = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<ProfileRow> custom({
    Expression<String>? updatedAt,
    Expression<String>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? pending,
    Expression<String>? syncBase,
    Expression<String>? syncIssue,
    Expression<String>? syncIssueReason,
    Expression<String>? syncTheirs,
    Expression<String>? id,
    Expression<String>? fullName,
    Expression<String>? roleTitle,
    Expression<String>? phone,
    Expression<String>? contactLine,
    Expression<String>? defaultOrganizationId,
    Expression<String>? organizationName,
    Expression<String>? organizationSlug,
    Expression<String>? organizationAccentColor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (pending != null) 'pending': pending,
      if (syncBase != null) 'sync_base': syncBase,
      if (syncIssue != null) 'sync_issue': syncIssue,
      if (syncIssueReason != null) 'sync_issue_reason': syncIssueReason,
      if (syncTheirs != null) 'sync_theirs': syncTheirs,
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (roleTitle != null) 'role_title': roleTitle,
      if (phone != null) 'phone': phone,
      if (contactLine != null) 'contact_line': contactLine,
      if (defaultOrganizationId != null)
        'default_organization_id': defaultOrganizationId,
      if (organizationName != null) 'organization_name': organizationName,
      if (organizationSlug != null) 'organization_slug': organizationSlug,
      if (organizationAccentColor != null)
        'organization_accent_color': organizationAccentColor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfileTableCompanion copyWith({
    Value<String?>? updatedAt,
    Value<String?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? pending,
    Value<String?>? syncBase,
    Value<String?>? syncIssue,
    Value<String?>? syncIssueReason,
    Value<String?>? syncTheirs,
    Value<String>? id,
    Value<String?>? fullName,
    Value<String?>? roleTitle,
    Value<String?>? phone,
    Value<String?>? contactLine,
    Value<String?>? defaultOrganizationId,
    Value<String?>? organizationName,
    Value<String?>? organizationSlug,
    Value<String?>? organizationAccentColor,
    Value<int>? rowid,
  }) {
    return ProfileTableCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      pending: pending ?? this.pending,
      syncBase: syncBase ?? this.syncBase,
      syncIssue: syncIssue ?? this.syncIssue,
      syncIssueReason: syncIssueReason ?? this.syncIssueReason,
      syncTheirs: syncTheirs ?? this.syncTheirs,
      id: id ?? this.id,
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (syncBase.present) {
      map['sync_base'] = Variable<String>(syncBase.value);
    }
    if (syncIssue.present) {
      map['sync_issue'] = Variable<String>(syncIssue.value);
    }
    if (syncIssueReason.present) {
      map['sync_issue_reason'] = Variable<String>(syncIssueReason.value);
    }
    if (syncTheirs.present) {
      map['sync_theirs'] = Variable<String>(syncTheirs.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (roleTitle.present) {
      map['role_title'] = Variable<String>(roleTitle.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (contactLine.present) {
      map['contact_line'] = Variable<String>(contactLine.value);
    }
    if (defaultOrganizationId.present) {
      map['default_organization_id'] = Variable<String>(
        defaultOrganizationId.value,
      );
    }
    if (organizationName.present) {
      map['organization_name'] = Variable<String>(organizationName.value);
    }
    if (organizationSlug.present) {
      map['organization_slug'] = Variable<String>(organizationSlug.value);
    }
    if (organizationAccentColor.present) {
      map['organization_accent_color'] = Variable<String>(
        organizationAccentColor.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfileTableCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('pending: $pending, ')
          ..write('syncBase: $syncBase, ')
          ..write('syncIssue: $syncIssue, ')
          ..write('syncIssueReason: $syncIssueReason, ')
          ..write('syncTheirs: $syncTheirs, ')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('roleTitle: $roleTitle, ')
          ..write('phone: $phone, ')
          ..write('contactLine: $contactLine, ')
          ..write('defaultOrganizationId: $defaultOrganizationId, ')
          ..write('organizationName: $organizationName, ')
          ..write('organizationSlug: $organizationSlug, ')
          ..write('organizationAccentColor: $organizationAccentColor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DraftTableTable draftTable = $DraftTableTable(this);
  late final $SignatureTableTable signatureTable = $SignatureTableTable(this);
  late final $ProfileTableTable profileTable = $ProfileTableTable(this);
  late final DraftDao draftDao = DraftDao(this as AppDatabase);
  late final SignatureDao signatureDao = SignatureDao(this as AppDatabase);
  late final ProfileDao profileDao = ProfileDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    draftTable,
    signatureTable,
    profileTable,
  ];
}

typedef $$DraftTableTableCreateCompanionBuilder =
    DraftTableCompanion Function({
      Value<String?> updatedAt,
      Value<String?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> pending,
      Value<String?> syncBase,
      Value<String?> syncIssue,
      Value<String?> syncIssueReason,
      Value<String?> syncTheirs,
      required String id,
      required String caption,
      Value<String> channels,
      required String format,
      Value<String?> placement,
      Value<String?> imagePath,
      Value<Uint8List?> image,
      Value<String> kind,
      Value<String?> topic,
      Value<String?> body,
      Value<String?> title,
      Value<String?> contract,
      Value<String?> city,
      Value<String?> area,
      Value<String?> sqm,
      Value<String?> rooms,
      Value<String?> baths,
      Value<String?> price,
      Value<String?> pricePeriod,
      Value<String?> energyClass,
      Value<String?> referenceCode,
      Value<String?> coverImageUrl,
      Value<String?> importedSourceUrl,
      Value<String?> templateId,
      Value<double?> cropX,
      Value<double?> cropY,
      Value<bool?> showPrice,
      Value<bool?> showFacts,
      Value<String?> postKind,
      Value<String?> openHouseDate,
      Value<String?> openHouseStart,
      Value<String?> openHouseEnd,
      Value<String?> soldInDays,
      Value<String?> brandName,
      Value<String?> brandRole,
      Value<String?> brandContact,
      Value<String?> signatureText,
      Value<String?> portraitUrl,
      Value<double?> portraitScale,
      Value<double?> portraitX,
      Value<double?> portraitY,
      Value<String?> logoUrl,
      Value<bool?> logoOnDark,
      Value<String?> editedAt,
      Value<int> rowid,
    });
typedef $$DraftTableTableUpdateCompanionBuilder =
    DraftTableCompanion Function({
      Value<String?> updatedAt,
      Value<String?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> pending,
      Value<String?> syncBase,
      Value<String?> syncIssue,
      Value<String?> syncIssueReason,
      Value<String?> syncTheirs,
      Value<String> id,
      Value<String> caption,
      Value<String> channels,
      Value<String> format,
      Value<String?> placement,
      Value<String?> imagePath,
      Value<Uint8List?> image,
      Value<String> kind,
      Value<String?> topic,
      Value<String?> body,
      Value<String?> title,
      Value<String?> contract,
      Value<String?> city,
      Value<String?> area,
      Value<String?> sqm,
      Value<String?> rooms,
      Value<String?> baths,
      Value<String?> price,
      Value<String?> pricePeriod,
      Value<String?> energyClass,
      Value<String?> referenceCode,
      Value<String?> coverImageUrl,
      Value<String?> importedSourceUrl,
      Value<String?> templateId,
      Value<double?> cropX,
      Value<double?> cropY,
      Value<bool?> showPrice,
      Value<bool?> showFacts,
      Value<String?> postKind,
      Value<String?> openHouseDate,
      Value<String?> openHouseStart,
      Value<String?> openHouseEnd,
      Value<String?> soldInDays,
      Value<String?> brandName,
      Value<String?> brandRole,
      Value<String?> brandContact,
      Value<String?> signatureText,
      Value<String?> portraitUrl,
      Value<double?> portraitScale,
      Value<double?> portraitX,
      Value<double?> portraitY,
      Value<String?> logoUrl,
      Value<bool?> logoOnDark,
      Value<String?> editedAt,
      Value<int> rowid,
    });

class $$DraftTableTableFilterComposer
    extends Composer<_$AppDatabase, $DraftTableTable> {
  $$DraftTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncBase => $composableBuilder(
    column: $table.syncBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncIssue => $composableBuilder(
    column: $table.syncIssue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncIssueReason => $composableBuilder(
    column: $table.syncIssueReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncTheirs => $composableBuilder(
    column: $table.syncTheirs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channels => $composableBuilder(
    column: $table.channels,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get placement => $composableBuilder(
    column: $table.placement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contract => $composableBuilder(
    column: $table.contract,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get area => $composableBuilder(
    column: $table.area,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sqm => $composableBuilder(
    column: $table.sqm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rooms => $composableBuilder(
    column: $table.rooms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get baths => $composableBuilder(
    column: $table.baths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pricePeriod => $composableBuilder(
    column: $table.pricePeriod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get energyClass => $composableBuilder(
    column: $table.energyClass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceCode => $composableBuilder(
    column: $table.referenceCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverImageUrl => $composableBuilder(
    column: $table.coverImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get importedSourceUrl => $composableBuilder(
    column: $table.importedSourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cropX => $composableBuilder(
    column: $table.cropX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cropY => $composableBuilder(
    column: $table.cropY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showPrice => $composableBuilder(
    column: $table.showPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showFacts => $composableBuilder(
    column: $table.showFacts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get postKind => $composableBuilder(
    column: $table.postKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openHouseDate => $composableBuilder(
    column: $table.openHouseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openHouseStart => $composableBuilder(
    column: $table.openHouseStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openHouseEnd => $composableBuilder(
    column: $table.openHouseEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get soldInDays => $composableBuilder(
    column: $table.soldInDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandName => $composableBuilder(
    column: $table.brandName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandRole => $composableBuilder(
    column: $table.brandRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandContact => $composableBuilder(
    column: $table.brandContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signatureText => $composableBuilder(
    column: $table.signatureText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portraitUrl => $composableBuilder(
    column: $table.portraitUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get portraitScale => $composableBuilder(
    column: $table.portraitScale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get portraitX => $composableBuilder(
    column: $table.portraitX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get portraitY => $composableBuilder(
    column: $table.portraitY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoUrl => $composableBuilder(
    column: $table.logoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get logoOnDark => $composableBuilder(
    column: $table.logoOnDark,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get editedAt => $composableBuilder(
    column: $table.editedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DraftTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DraftTableTable> {
  $$DraftTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncBase => $composableBuilder(
    column: $table.syncBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncIssue => $composableBuilder(
    column: $table.syncIssue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncIssueReason => $composableBuilder(
    column: $table.syncIssueReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncTheirs => $composableBuilder(
    column: $table.syncTheirs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channels => $composableBuilder(
    column: $table.channels,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get placement => $composableBuilder(
    column: $table.placement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contract => $composableBuilder(
    column: $table.contract,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get area => $composableBuilder(
    column: $table.area,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sqm => $composableBuilder(
    column: $table.sqm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rooms => $composableBuilder(
    column: $table.rooms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baths => $composableBuilder(
    column: $table.baths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pricePeriod => $composableBuilder(
    column: $table.pricePeriod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get energyClass => $composableBuilder(
    column: $table.energyClass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceCode => $composableBuilder(
    column: $table.referenceCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverImageUrl => $composableBuilder(
    column: $table.coverImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get importedSourceUrl => $composableBuilder(
    column: $table.importedSourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cropX => $composableBuilder(
    column: $table.cropX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cropY => $composableBuilder(
    column: $table.cropY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showPrice => $composableBuilder(
    column: $table.showPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showFacts => $composableBuilder(
    column: $table.showFacts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get postKind => $composableBuilder(
    column: $table.postKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openHouseDate => $composableBuilder(
    column: $table.openHouseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openHouseStart => $composableBuilder(
    column: $table.openHouseStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openHouseEnd => $composableBuilder(
    column: $table.openHouseEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get soldInDays => $composableBuilder(
    column: $table.soldInDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandName => $composableBuilder(
    column: $table.brandName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandRole => $composableBuilder(
    column: $table.brandRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandContact => $composableBuilder(
    column: $table.brandContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signatureText => $composableBuilder(
    column: $table.signatureText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portraitUrl => $composableBuilder(
    column: $table.portraitUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get portraitScale => $composableBuilder(
    column: $table.portraitScale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get portraitX => $composableBuilder(
    column: $table.portraitX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get portraitY => $composableBuilder(
    column: $table.portraitY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoUrl => $composableBuilder(
    column: $table.logoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get logoOnDark => $composableBuilder(
    column: $table.logoOnDark,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get editedAt => $composableBuilder(
    column: $table.editedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DraftTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DraftTableTable> {
  $$DraftTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);

  GeneratedColumn<String> get syncBase =>
      $composableBuilder(column: $table.syncBase, builder: (column) => column);

  GeneratedColumn<String> get syncIssue =>
      $composableBuilder(column: $table.syncIssue, builder: (column) => column);

  GeneratedColumn<String> get syncIssueReason => $composableBuilder(
    column: $table.syncIssueReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncTheirs => $composableBuilder(
    column: $table.syncTheirs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<String> get channels =>
      $composableBuilder(column: $table.channels, builder: (column) => column);

  GeneratedColumn<String> get format =>
      $composableBuilder(column: $table.format, builder: (column) => column);

  GeneratedColumn<String> get placement =>
      $composableBuilder(column: $table.placement, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<Uint8List> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get topic =>
      $composableBuilder(column: $table.topic, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get contract =>
      $composableBuilder(column: $table.contract, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get area =>
      $composableBuilder(column: $table.area, builder: (column) => column);

  GeneratedColumn<String> get sqm =>
      $composableBuilder(column: $table.sqm, builder: (column) => column);

  GeneratedColumn<String> get rooms =>
      $composableBuilder(column: $table.rooms, builder: (column) => column);

  GeneratedColumn<String> get baths =>
      $composableBuilder(column: $table.baths, builder: (column) => column);

  GeneratedColumn<String> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get pricePeriod => $composableBuilder(
    column: $table.pricePeriod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get energyClass => $composableBuilder(
    column: $table.energyClass,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceCode => $composableBuilder(
    column: $table.referenceCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coverImageUrl => $composableBuilder(
    column: $table.coverImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get importedSourceUrl => $composableBuilder(
    column: $table.importedSourceUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cropX =>
      $composableBuilder(column: $table.cropX, builder: (column) => column);

  GeneratedColumn<double> get cropY =>
      $composableBuilder(column: $table.cropY, builder: (column) => column);

  GeneratedColumn<bool> get showPrice =>
      $composableBuilder(column: $table.showPrice, builder: (column) => column);

  GeneratedColumn<bool> get showFacts =>
      $composableBuilder(column: $table.showFacts, builder: (column) => column);

  GeneratedColumn<String> get postKind =>
      $composableBuilder(column: $table.postKind, builder: (column) => column);

  GeneratedColumn<String> get openHouseDate => $composableBuilder(
    column: $table.openHouseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get openHouseStart => $composableBuilder(
    column: $table.openHouseStart,
    builder: (column) => column,
  );

  GeneratedColumn<String> get openHouseEnd => $composableBuilder(
    column: $table.openHouseEnd,
    builder: (column) => column,
  );

  GeneratedColumn<String> get soldInDays => $composableBuilder(
    column: $table.soldInDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get brandName =>
      $composableBuilder(column: $table.brandName, builder: (column) => column);

  GeneratedColumn<String> get brandRole =>
      $composableBuilder(column: $table.brandRole, builder: (column) => column);

  GeneratedColumn<String> get brandContact => $composableBuilder(
    column: $table.brandContact,
    builder: (column) => column,
  );

  GeneratedColumn<String> get signatureText => $composableBuilder(
    column: $table.signatureText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get portraitUrl => $composableBuilder(
    column: $table.portraitUrl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get portraitScale => $composableBuilder(
    column: $table.portraitScale,
    builder: (column) => column,
  );

  GeneratedColumn<double> get portraitX =>
      $composableBuilder(column: $table.portraitX, builder: (column) => column);

  GeneratedColumn<double> get portraitY =>
      $composableBuilder(column: $table.portraitY, builder: (column) => column);

  GeneratedColumn<String> get logoUrl =>
      $composableBuilder(column: $table.logoUrl, builder: (column) => column);

  GeneratedColumn<bool> get logoOnDark => $composableBuilder(
    column: $table.logoOnDark,
    builder: (column) => column,
  );

  GeneratedColumn<String> get editedAt =>
      $composableBuilder(column: $table.editedAt, builder: (column) => column);
}

class $$DraftTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DraftTableTable,
          DraftRow,
          $$DraftTableTableFilterComposer,
          $$DraftTableTableOrderingComposer,
          $$DraftTableTableAnnotationComposer,
          $$DraftTableTableCreateCompanionBuilder,
          $$DraftTableTableUpdateCompanionBuilder,
          (DraftRow, BaseReferences<_$AppDatabase, $DraftTableTable, DraftRow>),
          DraftRow,
          PrefetchHooks Function()
        > {
  $$DraftTableTableTableManager(_$AppDatabase db, $DraftTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DraftTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DraftTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DraftTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<String?> syncBase = const Value.absent(),
                Value<String?> syncIssue = const Value.absent(),
                Value<String?> syncIssueReason = const Value.absent(),
                Value<String?> syncTheirs = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> caption = const Value.absent(),
                Value<String> channels = const Value.absent(),
                Value<String> format = const Value.absent(),
                Value<String?> placement = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<Uint8List?> image = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> topic = const Value.absent(),
                Value<String?> body = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> contract = const Value.absent(),
                Value<String?> city = const Value.absent(),
                Value<String?> area = const Value.absent(),
                Value<String?> sqm = const Value.absent(),
                Value<String?> rooms = const Value.absent(),
                Value<String?> baths = const Value.absent(),
                Value<String?> price = const Value.absent(),
                Value<String?> pricePeriod = const Value.absent(),
                Value<String?> energyClass = const Value.absent(),
                Value<String?> referenceCode = const Value.absent(),
                Value<String?> coverImageUrl = const Value.absent(),
                Value<String?> importedSourceUrl = const Value.absent(),
                Value<String?> templateId = const Value.absent(),
                Value<double?> cropX = const Value.absent(),
                Value<double?> cropY = const Value.absent(),
                Value<bool?> showPrice = const Value.absent(),
                Value<bool?> showFacts = const Value.absent(),
                Value<String?> postKind = const Value.absent(),
                Value<String?> openHouseDate = const Value.absent(),
                Value<String?> openHouseStart = const Value.absent(),
                Value<String?> openHouseEnd = const Value.absent(),
                Value<String?> soldInDays = const Value.absent(),
                Value<String?> brandName = const Value.absent(),
                Value<String?> brandRole = const Value.absent(),
                Value<String?> brandContact = const Value.absent(),
                Value<String?> signatureText = const Value.absent(),
                Value<String?> portraitUrl = const Value.absent(),
                Value<double?> portraitScale = const Value.absent(),
                Value<double?> portraitX = const Value.absent(),
                Value<double?> portraitY = const Value.absent(),
                Value<String?> logoUrl = const Value.absent(),
                Value<bool?> logoOnDark = const Value.absent(),
                Value<String?> editedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DraftTableCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                pending: pending,
                syncBase: syncBase,
                syncIssue: syncIssue,
                syncIssueReason: syncIssueReason,
                syncTheirs: syncTheirs,
                id: id,
                caption: caption,
                channels: channels,
                format: format,
                placement: placement,
                imagePath: imagePath,
                image: image,
                kind: kind,
                topic: topic,
                body: body,
                title: title,
                contract: contract,
                city: city,
                area: area,
                sqm: sqm,
                rooms: rooms,
                baths: baths,
                price: price,
                pricePeriod: pricePeriod,
                energyClass: energyClass,
                referenceCode: referenceCode,
                coverImageUrl: coverImageUrl,
                importedSourceUrl: importedSourceUrl,
                templateId: templateId,
                cropX: cropX,
                cropY: cropY,
                showPrice: showPrice,
                showFacts: showFacts,
                postKind: postKind,
                openHouseDate: openHouseDate,
                openHouseStart: openHouseStart,
                openHouseEnd: openHouseEnd,
                soldInDays: soldInDays,
                brandName: brandName,
                brandRole: brandRole,
                brandContact: brandContact,
                signatureText: signatureText,
                portraitUrl: portraitUrl,
                portraitScale: portraitScale,
                portraitX: portraitX,
                portraitY: portraitY,
                logoUrl: logoUrl,
                logoOnDark: logoOnDark,
                editedAt: editedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<String?> syncBase = const Value.absent(),
                Value<String?> syncIssue = const Value.absent(),
                Value<String?> syncIssueReason = const Value.absent(),
                Value<String?> syncTheirs = const Value.absent(),
                required String id,
                required String caption,
                Value<String> channels = const Value.absent(),
                required String format,
                Value<String?> placement = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<Uint8List?> image = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> topic = const Value.absent(),
                Value<String?> body = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> contract = const Value.absent(),
                Value<String?> city = const Value.absent(),
                Value<String?> area = const Value.absent(),
                Value<String?> sqm = const Value.absent(),
                Value<String?> rooms = const Value.absent(),
                Value<String?> baths = const Value.absent(),
                Value<String?> price = const Value.absent(),
                Value<String?> pricePeriod = const Value.absent(),
                Value<String?> energyClass = const Value.absent(),
                Value<String?> referenceCode = const Value.absent(),
                Value<String?> coverImageUrl = const Value.absent(),
                Value<String?> importedSourceUrl = const Value.absent(),
                Value<String?> templateId = const Value.absent(),
                Value<double?> cropX = const Value.absent(),
                Value<double?> cropY = const Value.absent(),
                Value<bool?> showPrice = const Value.absent(),
                Value<bool?> showFacts = const Value.absent(),
                Value<String?> postKind = const Value.absent(),
                Value<String?> openHouseDate = const Value.absent(),
                Value<String?> openHouseStart = const Value.absent(),
                Value<String?> openHouseEnd = const Value.absent(),
                Value<String?> soldInDays = const Value.absent(),
                Value<String?> brandName = const Value.absent(),
                Value<String?> brandRole = const Value.absent(),
                Value<String?> brandContact = const Value.absent(),
                Value<String?> signatureText = const Value.absent(),
                Value<String?> portraitUrl = const Value.absent(),
                Value<double?> portraitScale = const Value.absent(),
                Value<double?> portraitX = const Value.absent(),
                Value<double?> portraitY = const Value.absent(),
                Value<String?> logoUrl = const Value.absent(),
                Value<bool?> logoOnDark = const Value.absent(),
                Value<String?> editedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DraftTableCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                pending: pending,
                syncBase: syncBase,
                syncIssue: syncIssue,
                syncIssueReason: syncIssueReason,
                syncTheirs: syncTheirs,
                id: id,
                caption: caption,
                channels: channels,
                format: format,
                placement: placement,
                imagePath: imagePath,
                image: image,
                kind: kind,
                topic: topic,
                body: body,
                title: title,
                contract: contract,
                city: city,
                area: area,
                sqm: sqm,
                rooms: rooms,
                baths: baths,
                price: price,
                pricePeriod: pricePeriod,
                energyClass: energyClass,
                referenceCode: referenceCode,
                coverImageUrl: coverImageUrl,
                importedSourceUrl: importedSourceUrl,
                templateId: templateId,
                cropX: cropX,
                cropY: cropY,
                showPrice: showPrice,
                showFacts: showFacts,
                postKind: postKind,
                openHouseDate: openHouseDate,
                openHouseStart: openHouseStart,
                openHouseEnd: openHouseEnd,
                soldInDays: soldInDays,
                brandName: brandName,
                brandRole: brandRole,
                brandContact: brandContact,
                signatureText: signatureText,
                portraitUrl: portraitUrl,
                portraitScale: portraitScale,
                portraitX: portraitX,
                portraitY: portraitY,
                logoUrl: logoUrl,
                logoOnDark: logoOnDark,
                editedAt: editedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DraftTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DraftTableTable,
      DraftRow,
      $$DraftTableTableFilterComposer,
      $$DraftTableTableOrderingComposer,
      $$DraftTableTableAnnotationComposer,
      $$DraftTableTableCreateCompanionBuilder,
      $$DraftTableTableUpdateCompanionBuilder,
      (DraftRow, BaseReferences<_$AppDatabase, $DraftTableTable, DraftRow>),
      DraftRow,
      PrefetchHooks Function()
    >;
typedef $$SignatureTableTableCreateCompanionBuilder =
    SignatureTableCompanion Function({
      Value<String?> updatedAt,
      Value<String?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> pending,
      Value<String?> syncBase,
      Value<String?> syncIssue,
      Value<String?> syncIssueReason,
      Value<String?> syncTheirs,
      required String id,
      required String kind,
      Value<String?> name,
      Value<String?> role,
      Value<String?> contact,
      Value<String?> signatureText,
      Value<String?> portraitRef,
      Value<double?> portraitScale,
      Value<double?> portraitX,
      Value<double?> portraitY,
      Value<String?> logoRef,
      Value<String?> logoDarkRef,
      Value<bool?> logoOnDark,
      Value<int> rowid,
    });
typedef $$SignatureTableTableUpdateCompanionBuilder =
    SignatureTableCompanion Function({
      Value<String?> updatedAt,
      Value<String?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> pending,
      Value<String?> syncBase,
      Value<String?> syncIssue,
      Value<String?> syncIssueReason,
      Value<String?> syncTheirs,
      Value<String> id,
      Value<String> kind,
      Value<String?> name,
      Value<String?> role,
      Value<String?> contact,
      Value<String?> signatureText,
      Value<String?> portraitRef,
      Value<double?> portraitScale,
      Value<double?> portraitX,
      Value<double?> portraitY,
      Value<String?> logoRef,
      Value<String?> logoDarkRef,
      Value<bool?> logoOnDark,
      Value<int> rowid,
    });

class $$SignatureTableTableFilterComposer
    extends Composer<_$AppDatabase, $SignatureTableTable> {
  $$SignatureTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncBase => $composableBuilder(
    column: $table.syncBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncIssue => $composableBuilder(
    column: $table.syncIssue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncIssueReason => $composableBuilder(
    column: $table.syncIssueReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncTheirs => $composableBuilder(
    column: $table.syncTheirs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contact => $composableBuilder(
    column: $table.contact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signatureText => $composableBuilder(
    column: $table.signatureText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portraitRef => $composableBuilder(
    column: $table.portraitRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get portraitScale => $composableBuilder(
    column: $table.portraitScale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get portraitX => $composableBuilder(
    column: $table.portraitX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get portraitY => $composableBuilder(
    column: $table.portraitY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoRef => $composableBuilder(
    column: $table.logoRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoDarkRef => $composableBuilder(
    column: $table.logoDarkRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get logoOnDark => $composableBuilder(
    column: $table.logoOnDark,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SignatureTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SignatureTableTable> {
  $$SignatureTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncBase => $composableBuilder(
    column: $table.syncBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncIssue => $composableBuilder(
    column: $table.syncIssue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncIssueReason => $composableBuilder(
    column: $table.syncIssueReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncTheirs => $composableBuilder(
    column: $table.syncTheirs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contact => $composableBuilder(
    column: $table.contact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signatureText => $composableBuilder(
    column: $table.signatureText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portraitRef => $composableBuilder(
    column: $table.portraitRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get portraitScale => $composableBuilder(
    column: $table.portraitScale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get portraitX => $composableBuilder(
    column: $table.portraitX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get portraitY => $composableBuilder(
    column: $table.portraitY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoRef => $composableBuilder(
    column: $table.logoRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoDarkRef => $composableBuilder(
    column: $table.logoDarkRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get logoOnDark => $composableBuilder(
    column: $table.logoOnDark,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SignatureTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SignatureTableTable> {
  $$SignatureTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);

  GeneratedColumn<String> get syncBase =>
      $composableBuilder(column: $table.syncBase, builder: (column) => column);

  GeneratedColumn<String> get syncIssue =>
      $composableBuilder(column: $table.syncIssue, builder: (column) => column);

  GeneratedColumn<String> get syncIssueReason => $composableBuilder(
    column: $table.syncIssueReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncTheirs => $composableBuilder(
    column: $table.syncTheirs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get contact =>
      $composableBuilder(column: $table.contact, builder: (column) => column);

  GeneratedColumn<String> get signatureText => $composableBuilder(
    column: $table.signatureText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get portraitRef => $composableBuilder(
    column: $table.portraitRef,
    builder: (column) => column,
  );

  GeneratedColumn<double> get portraitScale => $composableBuilder(
    column: $table.portraitScale,
    builder: (column) => column,
  );

  GeneratedColumn<double> get portraitX =>
      $composableBuilder(column: $table.portraitX, builder: (column) => column);

  GeneratedColumn<double> get portraitY =>
      $composableBuilder(column: $table.portraitY, builder: (column) => column);

  GeneratedColumn<String> get logoRef =>
      $composableBuilder(column: $table.logoRef, builder: (column) => column);

  GeneratedColumn<String> get logoDarkRef => $composableBuilder(
    column: $table.logoDarkRef,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get logoOnDark => $composableBuilder(
    column: $table.logoOnDark,
    builder: (column) => column,
  );
}

class $$SignatureTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SignatureTableTable,
          SignatureRow,
          $$SignatureTableTableFilterComposer,
          $$SignatureTableTableOrderingComposer,
          $$SignatureTableTableAnnotationComposer,
          $$SignatureTableTableCreateCompanionBuilder,
          $$SignatureTableTableUpdateCompanionBuilder,
          (
            SignatureRow,
            BaseReferences<_$AppDatabase, $SignatureTableTable, SignatureRow>,
          ),
          SignatureRow,
          PrefetchHooks Function()
        > {
  $$SignatureTableTableTableManager(
    _$AppDatabase db,
    $SignatureTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SignatureTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SignatureTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SignatureTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<String?> syncBase = const Value.absent(),
                Value<String?> syncIssue = const Value.absent(),
                Value<String?> syncIssueReason = const Value.absent(),
                Value<String?> syncTheirs = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> role = const Value.absent(),
                Value<String?> contact = const Value.absent(),
                Value<String?> signatureText = const Value.absent(),
                Value<String?> portraitRef = const Value.absent(),
                Value<double?> portraitScale = const Value.absent(),
                Value<double?> portraitX = const Value.absent(),
                Value<double?> portraitY = const Value.absent(),
                Value<String?> logoRef = const Value.absent(),
                Value<String?> logoDarkRef = const Value.absent(),
                Value<bool?> logoOnDark = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SignatureTableCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                pending: pending,
                syncBase: syncBase,
                syncIssue: syncIssue,
                syncIssueReason: syncIssueReason,
                syncTheirs: syncTheirs,
                id: id,
                kind: kind,
                name: name,
                role: role,
                contact: contact,
                signatureText: signatureText,
                portraitRef: portraitRef,
                portraitScale: portraitScale,
                portraitX: portraitX,
                portraitY: portraitY,
                logoRef: logoRef,
                logoDarkRef: logoDarkRef,
                logoOnDark: logoOnDark,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<String?> syncBase = const Value.absent(),
                Value<String?> syncIssue = const Value.absent(),
                Value<String?> syncIssueReason = const Value.absent(),
                Value<String?> syncTheirs = const Value.absent(),
                required String id,
                required String kind,
                Value<String?> name = const Value.absent(),
                Value<String?> role = const Value.absent(),
                Value<String?> contact = const Value.absent(),
                Value<String?> signatureText = const Value.absent(),
                Value<String?> portraitRef = const Value.absent(),
                Value<double?> portraitScale = const Value.absent(),
                Value<double?> portraitX = const Value.absent(),
                Value<double?> portraitY = const Value.absent(),
                Value<String?> logoRef = const Value.absent(),
                Value<String?> logoDarkRef = const Value.absent(),
                Value<bool?> logoOnDark = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SignatureTableCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                pending: pending,
                syncBase: syncBase,
                syncIssue: syncIssue,
                syncIssueReason: syncIssueReason,
                syncTheirs: syncTheirs,
                id: id,
                kind: kind,
                name: name,
                role: role,
                contact: contact,
                signatureText: signatureText,
                portraitRef: portraitRef,
                portraitScale: portraitScale,
                portraitX: portraitX,
                portraitY: portraitY,
                logoRef: logoRef,
                logoDarkRef: logoDarkRef,
                logoOnDark: logoOnDark,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SignatureTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SignatureTableTable,
      SignatureRow,
      $$SignatureTableTableFilterComposer,
      $$SignatureTableTableOrderingComposer,
      $$SignatureTableTableAnnotationComposer,
      $$SignatureTableTableCreateCompanionBuilder,
      $$SignatureTableTableUpdateCompanionBuilder,
      (
        SignatureRow,
        BaseReferences<_$AppDatabase, $SignatureTableTable, SignatureRow>,
      ),
      SignatureRow,
      PrefetchHooks Function()
    >;
typedef $$ProfileTableTableCreateCompanionBuilder =
    ProfileTableCompanion Function({
      Value<String?> updatedAt,
      Value<String?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> pending,
      Value<String?> syncBase,
      Value<String?> syncIssue,
      Value<String?> syncIssueReason,
      Value<String?> syncTheirs,
      required String id,
      Value<String?> fullName,
      Value<String?> roleTitle,
      Value<String?> phone,
      Value<String?> contactLine,
      Value<String?> defaultOrganizationId,
      Value<String?> organizationName,
      Value<String?> organizationSlug,
      Value<String?> organizationAccentColor,
      Value<int> rowid,
    });
typedef $$ProfileTableTableUpdateCompanionBuilder =
    ProfileTableCompanion Function({
      Value<String?> updatedAt,
      Value<String?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> pending,
      Value<String?> syncBase,
      Value<String?> syncIssue,
      Value<String?> syncIssueReason,
      Value<String?> syncTheirs,
      Value<String> id,
      Value<String?> fullName,
      Value<String?> roleTitle,
      Value<String?> phone,
      Value<String?> contactLine,
      Value<String?> defaultOrganizationId,
      Value<String?> organizationName,
      Value<String?> organizationSlug,
      Value<String?> organizationAccentColor,
      Value<int> rowid,
    });

class $$ProfileTableTableFilterComposer
    extends Composer<_$AppDatabase, $ProfileTableTable> {
  $$ProfileTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncBase => $composableBuilder(
    column: $table.syncBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncIssue => $composableBuilder(
    column: $table.syncIssue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncIssueReason => $composableBuilder(
    column: $table.syncIssueReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncTheirs => $composableBuilder(
    column: $table.syncTheirs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roleTitle => $composableBuilder(
    column: $table.roleTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactLine => $composableBuilder(
    column: $table.contactLine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultOrganizationId => $composableBuilder(
    column: $table.defaultOrganizationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get organizationName => $composableBuilder(
    column: $table.organizationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get organizationSlug => $composableBuilder(
    column: $table.organizationSlug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get organizationAccentColor => $composableBuilder(
    column: $table.organizationAccentColor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfileTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfileTableTable> {
  $$ProfileTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncBase => $composableBuilder(
    column: $table.syncBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncIssue => $composableBuilder(
    column: $table.syncIssue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncIssueReason => $composableBuilder(
    column: $table.syncIssueReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncTheirs => $composableBuilder(
    column: $table.syncTheirs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roleTitle => $composableBuilder(
    column: $table.roleTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactLine => $composableBuilder(
    column: $table.contactLine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultOrganizationId => $composableBuilder(
    column: $table.defaultOrganizationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get organizationName => $composableBuilder(
    column: $table.organizationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get organizationSlug => $composableBuilder(
    column: $table.organizationSlug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get organizationAccentColor => $composableBuilder(
    column: $table.organizationAccentColor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfileTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfileTableTable> {
  $$ProfileTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);

  GeneratedColumn<String> get syncBase =>
      $composableBuilder(column: $table.syncBase, builder: (column) => column);

  GeneratedColumn<String> get syncIssue =>
      $composableBuilder(column: $table.syncIssue, builder: (column) => column);

  GeneratedColumn<String> get syncIssueReason => $composableBuilder(
    column: $table.syncIssueReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncTheirs => $composableBuilder(
    column: $table.syncTheirs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get roleTitle =>
      $composableBuilder(column: $table.roleTitle, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get contactLine => $composableBuilder(
    column: $table.contactLine,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultOrganizationId => $composableBuilder(
    column: $table.defaultOrganizationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get organizationName => $composableBuilder(
    column: $table.organizationName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get organizationSlug => $composableBuilder(
    column: $table.organizationSlug,
    builder: (column) => column,
  );

  GeneratedColumn<String> get organizationAccentColor => $composableBuilder(
    column: $table.organizationAccentColor,
    builder: (column) => column,
  );
}

class $$ProfileTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfileTableTable,
          ProfileRow,
          $$ProfileTableTableFilterComposer,
          $$ProfileTableTableOrderingComposer,
          $$ProfileTableTableAnnotationComposer,
          $$ProfileTableTableCreateCompanionBuilder,
          $$ProfileTableTableUpdateCompanionBuilder,
          (
            ProfileRow,
            BaseReferences<_$AppDatabase, $ProfileTableTable, ProfileRow>,
          ),
          ProfileRow,
          PrefetchHooks Function()
        > {
  $$ProfileTableTableTableManager(_$AppDatabase db, $ProfileTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfileTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfileTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfileTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<String?> syncBase = const Value.absent(),
                Value<String?> syncIssue = const Value.absent(),
                Value<String?> syncIssueReason = const Value.absent(),
                Value<String?> syncTheirs = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String?> fullName = const Value.absent(),
                Value<String?> roleTitle = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> contactLine = const Value.absent(),
                Value<String?> defaultOrganizationId = const Value.absent(),
                Value<String?> organizationName = const Value.absent(),
                Value<String?> organizationSlug = const Value.absent(),
                Value<String?> organizationAccentColor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfileTableCompanion(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                pending: pending,
                syncBase: syncBase,
                syncIssue: syncIssue,
                syncIssueReason: syncIssueReason,
                syncTheirs: syncTheirs,
                id: id,
                fullName: fullName,
                roleTitle: roleTitle,
                phone: phone,
                contactLine: contactLine,
                defaultOrganizationId: defaultOrganizationId,
                organizationName: organizationName,
                organizationSlug: organizationSlug,
                organizationAccentColor: organizationAccentColor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<String?> syncBase = const Value.absent(),
                Value<String?> syncIssue = const Value.absent(),
                Value<String?> syncIssueReason = const Value.absent(),
                Value<String?> syncTheirs = const Value.absent(),
                required String id,
                Value<String?> fullName = const Value.absent(),
                Value<String?> roleTitle = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> contactLine = const Value.absent(),
                Value<String?> defaultOrganizationId = const Value.absent(),
                Value<String?> organizationName = const Value.absent(),
                Value<String?> organizationSlug = const Value.absent(),
                Value<String?> organizationAccentColor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfileTableCompanion.insert(
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                pending: pending,
                syncBase: syncBase,
                syncIssue: syncIssue,
                syncIssueReason: syncIssueReason,
                syncTheirs: syncTheirs,
                id: id,
                fullName: fullName,
                roleTitle: roleTitle,
                phone: phone,
                contactLine: contactLine,
                defaultOrganizationId: defaultOrganizationId,
                organizationName: organizationName,
                organizationSlug: organizationSlug,
                organizationAccentColor: organizationAccentColor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfileTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfileTableTable,
      ProfileRow,
      $$ProfileTableTableFilterComposer,
      $$ProfileTableTableOrderingComposer,
      $$ProfileTableTableAnnotationComposer,
      $$ProfileTableTableCreateCompanionBuilder,
      $$ProfileTableTableUpdateCompanionBuilder,
      (
        ProfileRow,
        BaseReferences<_$AppDatabase, $ProfileTableTable, ProfileRow>,
      ),
      ProfileRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DraftTableTableTableManager get draftTable =>
      $$DraftTableTableTableManager(_db, _db.draftTable);
  $$SignatureTableTableTableManager get signatureTable =>
      $$SignatureTableTableTableManager(_db, _db.signatureTable);
  $$ProfileTableTableTableManager get profileTable =>
      $$ProfileTableTableTableManager(_db, _db.profileTable);
}
