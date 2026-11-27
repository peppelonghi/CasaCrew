import 'package:flutter/material.dart';

class CasacrewStatusIndicator extends StatefulWidget {
  /// The status to display:
  /// 1 = Online
  /// 0 = Offline
  /// -1 = Unknown
  final int status;

  const CasacrewStatusIndicator({super.key, required this.status});

  @override
  State<CasacrewStatusIndicator> createState() =>
      _CasacrewStatusIndicatorState();
}

class _CasacrewStatusIndicatorState extends State<CasacrewStatusIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    if (widget.status == 1 || widget.status == 2) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant CasacrewStatusIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    final isOnline = widget.status == 1 || widget.status == 2;
    if (isOnline && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!isOnline && _controller.isAnimating) {
      _controller.stop();
      _controller.value = 0; // reset
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final color = _getColor();
        final isOnline = widget.status == 1 || widget.status == 2;

        // Pulsing glow values based on the animation
        final double glowValue = isOnline ? _controller.value : 0.0;
        final double opacity = 0.4 + (0.4 * glowValue);
        final double spread = 1.0 + (2.0 * glowValue);
        final double blur = 4.0 + (6.0 * glowValue);

        return Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            border: Border.all(
              color: isOnline
                  ? Colors.white.withValues(alpha: 0.9)
                  : Colors.white.withValues(alpha: 0.3),
              width: 1.5,
            ),
            boxShadow: [
              if (isOnline)
                BoxShadow(
                  color: color.withValues(alpha: opacity),
                  blurRadius: blur,
                  spreadRadius: spread,
                ),
              if (!isOnline && widget.status != -1)
                BoxShadow(
                  color: color.withValues(alpha: 0.3),
                  blurRadius: 4,
                  spreadRadius: 1,
                ),
            ],
          ),
        );
      },
    );
  }

  Color _getColor() {
    switch (widget.status) {
      case 2:
        return const Color(0xFF007BFF); // Premium vivid blue
      case 1:
        return const Color(0xFF10B981); // Emerald Green
      case 0:
        return const Color(0xFFFF4C4C); // Soft glowing red
      default:
        return Colors.grey.shade600;
    }
  }
}
