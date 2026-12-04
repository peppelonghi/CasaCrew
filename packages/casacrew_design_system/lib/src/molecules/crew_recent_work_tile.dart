import 'package:flutter/material.dart';

import '../atomic/crew_text.dart';
import '../particles/crew_glass.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_icon_size.dart';
import '../tokens/casacrew_radius.dart';

/// A recent work in the "I tuoi lavori recenti" grid: graphic thumbnail,
/// title, meta line and date.
///
/// - [featured]: the first, larger work (bigger title, up to four lines).
/// - [wide]: web / tablet layout. The featured thumbnail shrinks to 62% and
///   is centred; the other tiles become rows with the thumbnail on the left.
class CrewRecentWorkTile extends StatelessWidget {
  final ImageProvider? thumbnail;
  final String title;
  final String meta;
  final String date;
  final VoidCallback? onTap;
  final bool featured;
  final bool wide;

  const CrewRecentWorkTile({
    super.key,
    this.thumbnail,
    required this.title,
    required this.meta,
    required this.date,
    this.onTap,
    this.featured = false,
    this.wide = false,
  });

  static const double _thumbAspectRatio = 4 / 5;
  static const double _rowThumbWidth = 96;
  static const double _wideFeaturedThumbFactor = 0.62;

  bool get _isRow => wide && !featured;

  double get _padding => featured ? (wide ? 16 : 14) : (wide ? 12 : 10);

  double get _gap => featured ? (wide ? 14 : 12) : (wide ? 12 : 10);

  @override
  Widget build(BuildContext context) {
    final copy = _Copy(
      title: title,
      meta: meta,
      date: date,
      featured: featured,
    );
    final thumb = _Thumb(
      image: thumbnail,
      borderRadius: featured ? CasacrewRadius.brField : CasacrewRadius.brM,
    );

    final Widget body;
    if (_isRow) {
      body = Row(
        children: [
          SizedBox(width: _rowThumbWidth, child: thumb),
          SizedBox(width: _gap),
          Expanded(child: copy),
        ],
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (featured && wide)
            Center(
              child: FractionallySizedBox(
                widthFactor: _wideFeaturedThumbFactor,
                child: thumb,
              ),
            )
          else
            thumb,
          SizedBox(height: _gap),
          copy,
        ],
      );
    }

    return Semantics(
      button: onTap != null,
      child: CrewGlass(
        borderRadius: CasacrewRadius.brPanel,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(padding: EdgeInsets.all(_padding), child: body),
          ),
        ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.image, required this.borderRadius});

  final ImageProvider? image;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final placeholder = ColoredBox(
      color: crew.fieldFill,
      child: Center(
        child: Icon(
          Icons.image_outlined,
          size: CasacrewIconSize.l,
          color: crew.textSecondary,
        ),
      ),
    );
    return ClipRRect(
      borderRadius: borderRadius,
      child: AspectRatio(
        aspectRatio: CrewRecentWorkTile._thumbAspectRatio,
        child: image == null
            ? placeholder
            : Image(
                image: image!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}

class _Copy extends StatelessWidget {
  const _Copy({
    required this.title,
    required this.meta,
    required this.date,
    required this.featured,
  });

  final String title;
  final String meta;
  final String date;
  final bool featured;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      if (featured)
        CrewText.titleLarge(
          title,
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
        )
      else
        CrewText.titleMedium(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      if (meta.isNotEmpty) ...[
        const SizedBox(height: 6),
        CrewText.bodySmall(meta, maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
      if (date.isNotEmpty) ...[
        const SizedBox(height: 6),
        CrewText.bodySmall(date),
      ],
    ],
  );
}
