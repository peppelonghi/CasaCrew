part of 'draft.dart';

/// Template e inquadratura: in comune tra immobile e argomento.
/// La foto sta nel soggetto: ogni ramo ha la sua.
class DraftLayout extends Equatable {
  const DraftLayout({
    this.templateId,
    this.cropX,
    this.cropY,
  });

  final String? templateId;
  final double? cropX;
  final double? cropY;

  DraftLayout copyWith({
    String? templateId,
    double? cropX,
    double? cropY,
  }) =>
      DraftLayout(
        templateId: templateId ?? this.templateId,
        cropX: cropX ?? this.cropX,
        cropY: cropY ?? this.cropY,
      );

  @override
  List<Object?> get props => [templateId, cropX, cropY];
}
