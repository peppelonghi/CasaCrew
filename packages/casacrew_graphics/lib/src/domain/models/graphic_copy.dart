/// Localized text copy rendered inside a graphic template.
class GraphicCopy {
  const GraphicCopy({
    this.heading = '',
    this.openHouseDetail = '',
    this.formattedPrice = '',
    this.facts = const [],
  });

  final String heading;
  final String openHouseDetail;
  final String formattedPrice;
  final List<String> facts;
}
