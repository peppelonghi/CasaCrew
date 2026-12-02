import 'package:flutter/widgets.dart';

/// Anteprima del logo dell'agenzia sullo sfondo con cui finirà in grafica
/// (vecchia app: `editorial-logo-preview`, blu Platinum o bianco).
class GraphicLogoPreview extends StatelessWidget {
  const GraphicLogoPreview({
    super.key,
    required this.logo,
    required this.onDark,
    this.height = 96,
  });

  final ImageProvider logo;
  final bool onDark;
  final double height;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: ColoredBox(
      color: onDark ? const Color(0xFF051B50) : const Color(0xFFFFFFFF),
      child: SizedBox(
        height: height,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Image(
            image: logo,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
      ),
    ),
  );
}
