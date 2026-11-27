import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CasacrewGradientButton extends StatelessWidget {
  final String title;
  final String? iconLeftPath;
  final String? iconRightPath;
  final VoidCallback onTap;
  final double height;
  final bool disabled;
  final bool backgroundIcon;
  final double? padding;

  const CasacrewGradientButton({
    super.key,
    required this.title,
    this.iconLeftPath,
    this.iconRightPath,
    required this.onTap,
    this.height = 70,
    this.disabled = false,
    this.backgroundIcon = true,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = colorScheme.primary;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: disabled ? colorScheme.surfaceContainerHighest : primaryColor,
        borderRadius: BorderRadius.circular(16),
        // Flat premium style: no heavy shadows, just clean flat color.
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: disabled ? null : onTap,
          child: Opacity(
            opacity: disabled ? 0.3 : 1.0,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                if (iconLeftPath != null)
                  Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      if (backgroundIcon)
                        Positioned(
                          left: 10,
                          child: Container(
                            width: height < 70 ? 30 : 40,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            height: height < 70 ? 30 : 40,
                          ),
                        ),
                      Positioned(
                        left: 15,
                        child: Container(
                          width: height < 70 ? 20 : 30,
                          height: height < 70 ? 20 : 30,
                          decoration: backgroundIcon
                              ? BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(10),
                                )
                              : null,
                          child: Center(
                            child: iconLeftPath!.toLowerCase().endsWith('.svg')
                                ? SvgPicture.asset(
                                    iconLeftPath!,
                                    width: 20,
                                    height: 20,
                                    colorFilter: ColorFilter.mode(
                                      colorScheme.onPrimary,
                                      BlendMode.srcIn,
                                    ),
                                  )
                                : Image.asset(
                                    iconLeftPath!,
                                    width: 20,
                                    height: 20,
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                Padding(
                  padding: EdgeInsets.only(
                    left: iconLeftPath != null && padding != null
                        ? padding!
                        : 0,
                    right: iconRightPath != null && padding != null
                        ? padding!
                        : 0,
                  ),
                  child: Center(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: colorScheme.onPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                if (backgroundIcon && iconRightPath != null)
                  Positioned(
                    right: 10,
                    child: Container(
                      width: height < 70 ? 30 : 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      height: height < 70 ? 30 : 40,
                    ),
                  ),
                if (iconRightPath != null)
                  Positioned(
                    right: 15,
                    child: Container(
                      width: height < 70 ? 20 : 30,
                      height: height < 70 ? 20 : 30,
                      decoration: backgroundIcon
                          ? BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            )
                          : null,
                      child: Center(
                        child: iconRightPath!.toLowerCase().endsWith('.svg')
                            ? SvgPicture.asset(
                                iconRightPath!,
                                width: 20,
                                height: 20,
                                colorFilter: ColorFilter.mode(
                                  colorScheme.onPrimary,
                                  BlendMode.srcIn,
                                ),
                              )
                            : Image.asset(
                                iconRightPath!,
                                width: 20,
                                height: 20,
                              ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
