// Casa Crew Glass · tema Flutter (dark + light)
//
// Uso:
//   MaterialApp(
//     theme: AppTheme.light,
//     darkTheme: AppTheme.dark,
//     themeMode: ThemeMode.system,
//   );
//
// Colori extra:  Theme.of(context).extension<CrewColors>()!
// Il font 'Inter' va dichiarato in pubspec.yaml.

import 'package:flutter/material.dart';

/// Stile di uno stato (chip, avvisi).
@immutable
class CrewTone {
  const CrewTone({required this.fg, required this.bg, required this.border});

  final Color fg;
  final Color bg;
  final Color border;

  static CrewTone lerp(CrewTone a, CrewTone b, double t) => CrewTone(
        fg: Color.lerp(a.fg, b.fg, t)!,
        bg: Color.lerp(a.bg, b.bg, t)!,
        border: Color.lerp(a.border, b.border, t)!,
      );
}

/// Token che ColorScheme non copre: sfondo, vetro, stati.
@immutable
class CrewColors extends ThemeExtension<CrewColors> {
  const CrewColors({
    required this.pageBackground,
    required this.backdrop,
    required this.glowPrimary,
    required this.glowAccent,
    required this.textSecondary,
    required this.link,
    required this.glassPanel,
    required this.glassPanelBorder,
    required this.glassOverlay,
    required this.glassOverlayBorder,
    required this.glassSolid,
    required this.glassShadow,
    required this.fieldFill,
    required this.fieldBorder,
    required this.success,
    required this.warning,
    required this.info,
    required this.neutral,
    required this.danger,
  });

  final Color pageBackground;
  final Color backdrop;
  final Color glowPrimary;
  final Color glowAccent;
  final Color textSecondary;
  final Color link;
  final Color glassPanel;
  final Color glassPanelBorder;
  final Color glassOverlay;
  final Color glassOverlayBorder;
  final Color glassSolid;
  final Color glassShadow;
  final Color fieldFill;
  final Color fieldBorder;
  final CrewTone success;
  final CrewTone warning;
  final CrewTone info;
  final CrewTone neutral;
  final CrewTone danger;

  static const dark = CrewColors(
    pageBackground: Color(0xFF101217),
    backdrop: Color(0xFF14161B),
    glowPrimary: Color(0x570066FF),
    glowAccent: Color(0x42B32B45),
    textSecondary: Color(0xFFAEB3C1),
    link: Color(0xFF8AB4FF),
    glassPanel: Color(0x6B181D27),
    glassPanelBorder: Color(0x2EFFFFFF),
    glassOverlay: Color(0xC2181D27),
    glassOverlayBorder: Color(0x38FFFFFF),
    glassSolid: Color(0xFF272D37),
    glassShadow: Color(0x3D000000),
    fieldFill: Color(0x8C0A0D14),
    fieldBorder: Color(0x33FFFFFF),
    success: CrewTone(fg: Color(0xFF9BE3B8), bg: Color(0x292EA064), border: Color(0x479BE3B8)),
    warning: CrewTone(fg: Color(0xFFFFD48A), bg: Color(0x29E3A43B), border: Color(0x47FFD48A)),
    info: CrewTone(fg: Color(0xFFA9CBFF), bg: Color(0x2E0066FF), border: Color(0x4DA9CBFF)),
    neutral: CrewTone(fg: Color(0xFFCDD1DB), bg: Color(0x14FFFFFF), border: Color(0x2EFFFFFF)),
    danger: CrewTone(fg: Color(0xFFFFB0B0), bg: Color(0x2EE52529), border: Color(0x4DFFB0B0)),
  );

  static const light = CrewColors(
    pageBackground: Color(0xFFE9ECF3),
    backdrop: Color(0xFFF1F3F8),
    glowPrimary: Color(0x2E0066FF),
    glowAccent: Color(0x1FB32B45),
    textSecondary: Color(0xFF4A5061),
    link: Color(0xFF0050C8),
    glassPanel: Color(0x9EFFFFFF),
    glassPanelBorder: Color(0x1F141E32),
    glassOverlay: Color(0xDBFFFFFF),
    glassOverlayBorder: Color(0x24141E32),
    glassSolid: Color(0xFFFFFFFF),
    glassShadow: Color(0x1F141E32),
    fieldFill: Color(0xCCFFFFFF),
    fieldBorder: Color(0xFF7A8194),
    success: CrewTone(fg: Color(0xFF0F5C37), bg: Color(0x242EA064), border: Color(0x470F5C37)),
    warning: CrewTone(fg: Color(0xFF704600), bg: Color(0x33E3A43B), border: Color(0x47704600)),
    info: CrewTone(fg: Color(0xFF0A469E), bg: Color(0x1F0066FF), border: Color(0x470A469E)),
    neutral: CrewTone(fg: Color(0xFF3F4554), bg: Color(0x14141E32), border: Color(0x2E141E32)),
    danger: CrewTone(fg: Color(0xFF9F1D18), bg: Color(0x1FE52529), border: Color(0x479F1D18)),
  );

  @override
  CrewColors copyWith({
    Color? pageBackground,
    Color? backdrop,
    Color? glowPrimary,
    Color? glowAccent,
    Color? textSecondary,
    Color? link,
    Color? glassPanel,
    Color? glassPanelBorder,
    Color? glassOverlay,
    Color? glassOverlayBorder,
    Color? glassSolid,
    Color? glassShadow,
    Color? fieldFill,
    Color? fieldBorder,
    CrewTone? success,
    CrewTone? warning,
    CrewTone? info,
    CrewTone? neutral,
    CrewTone? danger,
  }) =>
      CrewColors(
        pageBackground: pageBackground ?? this.pageBackground,
        backdrop: backdrop ?? this.backdrop,
        glowPrimary: glowPrimary ?? this.glowPrimary,
        glowAccent: glowAccent ?? this.glowAccent,
        textSecondary: textSecondary ?? this.textSecondary,
        link: link ?? this.link,
        glassPanel: glassPanel ?? this.glassPanel,
        glassPanelBorder: glassPanelBorder ?? this.glassPanelBorder,
        glassOverlay: glassOverlay ?? this.glassOverlay,
        glassOverlayBorder: glassOverlayBorder ?? this.glassOverlayBorder,
        glassSolid: glassSolid ?? this.glassSolid,
        glassShadow: glassShadow ?? this.glassShadow,
        fieldFill: fieldFill ?? this.fieldFill,
        fieldBorder: fieldBorder ?? this.fieldBorder,
        success: success ?? this.success,
        warning: warning ?? this.warning,
        info: info ?? this.info,
        neutral: neutral ?? this.neutral,
        danger: danger ?? this.danger,
      );

  @override
  CrewColors lerp(CrewColors? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return CrewColors(
      pageBackground: c(pageBackground, other.pageBackground),
      backdrop: c(backdrop, other.backdrop),
      glowPrimary: c(glowPrimary, other.glowPrimary),
      glowAccent: c(glowAccent, other.glowAccent),
      textSecondary: c(textSecondary, other.textSecondary),
      link: c(link, other.link),
      glassPanel: c(glassPanel, other.glassPanel),
      glassPanelBorder: c(glassPanelBorder, other.glassPanelBorder),
      glassOverlay: c(glassOverlay, other.glassOverlay),
      glassOverlayBorder: c(glassOverlayBorder, other.glassOverlayBorder),
      glassSolid: c(glassSolid, other.glassSolid),
      glassShadow: c(glassShadow, other.glassShadow),
      fieldFill: c(fieldFill, other.fieldFill),
      fieldBorder: c(fieldBorder, other.fieldBorder),
      success: CrewTone.lerp(success, other.success, t),
      warning: CrewTone.lerp(warning, other.warning, t),
      info: CrewTone.lerp(info, other.info, t),
      neutral: CrewTone.lerp(neutral, other.neutral, t),
      danger: CrewTone.lerp(danger, other.danger, t),
    );
  }
}

/// Accesso rapido a [CrewColors] dal [BuildContext].
extension CrewColorsContext on BuildContext {
  CrewColors get crewColors =>
      Theme.of(this).extension<CrewColors>() ?? CrewColors.dark;
}

/// Raggi e misure comuni ai due temi.
abstract final class CrewShape {
  static const double field = 14;
  static const double panel = 22;
  static const double overlay = 28;
  static const double minTouch = 44;
}

/// Parametri di sfocatura del vetro (uguali in dark e light).
abstract final class CrewBlur {
  static const double panel = 24;
  static const double overlay = 28;
}

abstract final class AppTheme {
  static const String fontFamily = 'Inter';

  static final ThemeData dark = _build(_darkScheme, CrewColors.dark);
  static final ThemeData light = _build(_lightScheme, CrewColors.light);

  static const _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF0066FF),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF12336B),
    onPrimaryContainer: Color(0xFFD6E4FF),
    secondary: Color(0xFF8AB4FF),
    onSecondary: Color(0xFF08244F),
    secondaryContainer: Color(0xFF1B2F52),
    onSecondaryContainer: Color(0xFFD6E4FF),
    error: Color(0xFFFF9C9C),
    onError: Color(0xFF4A0A0C),
    surface: Color(0xFF14161B),
    onSurface: Color(0xFFF5F6F9),
    onSurfaceVariant: Color(0xFFAEB3C1),
    surfaceContainerLowest: Color(0xFF101217),
    surfaceContainerLow: Color(0xFF191C23),
    surfaceContainer: Color(0xFF1D212A),
    surfaceContainerHigh: Color(0xFF222731),
    surfaceContainerHighest: Color(0xFF272D37),
    outline: Color(0xFF6F7585),
    outlineVariant: Color(0x1FFFFFFF),
    inverseSurface: Color(0xFFF1F3F8),
    onInverseSurface: Color(0xFF14161B),
    inversePrimary: Color(0xFF0050C8),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );

  static const _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF0066FF),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD6E4FF),
    onPrimaryContainer: Color(0xFF06285C),
    secondary: Color(0xFF0050C8),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFDDE8FF),
    onSecondaryContainer: Color(0xFF06285C),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFF1F3F8),
    onSurface: Color(0xFF14161B),
    onSurfaceVariant: Color(0xFF4A5061),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFFAFBFD),
    surfaceContainer: Color(0xFFF5F7FB),
    surfaceContainerHigh: Color(0xFFEDF0F6),
    surfaceContainerHighest: Color(0xFFE5E9F1),
    outline: Color(0xFF7A8194),
    outlineVariant: Color(0x1F141E32),
    inverseSurface: Color(0xFF272D37),
    onInverseSurface: Color(0xFFF5F6F9),
    inversePrimary: Color(0xFF8AB4FF),
    shadow: Color(0xFF141E32),
    scrim: Color(0xFF000000),
  );

  static TextStyle _style(double size, double line, FontWeight weight, double tracking) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size,
        height: line / size,
        fontWeight: weight,
        letterSpacing: tracking,
        leadingDistribution: TextLeadingDistribution.even,
      );

  static TextTheme _textTheme(Color primary, Color secondary) {
    final base = TextTheme(
      displayLarge: _style(57, 64, FontWeight.w700, -1.5),
      displayMedium: _style(45, 52, FontWeight.w700, -1.2),
      displaySmall: _style(36, 44, FontWeight.w700, -0.9),
      headlineLarge: _style(32, 40, FontWeight.w700, -0.8),
      headlineMedium: _style(28, 36, FontWeight.w700, -0.6),
      headlineSmall: _style(24, 32, FontWeight.w700, -0.4),
      titleLarge: _style(22, 28, FontWeight.w600, -0.3),
      titleMedium: _style(16, 24, FontWeight.w600, 0),
      titleSmall: _style(14, 20, FontWeight.w600, 0),
      bodyLarge: _style(16, 24, FontWeight.w400, 0),
      bodyMedium: _style(14, 20, FontWeight.w400, 0),
      bodySmall: _style(12, 16, FontWeight.w400, 0.2),
      labelLarge: _style(14, 20, FontWeight.w600, 0),
      labelMedium: _style(12, 16, FontWeight.w600, 0.2),
      labelSmall: _style(11, 16, FontWeight.w500, 0.2),
    ).apply(bodyColor: primary, displayColor: primary);

    return base.copyWith(bodySmall: base.bodySmall!.copyWith(color: secondary));
  }

  static ThemeData _build(ColorScheme scheme, CrewColors crew) {
    final isDark = scheme.brightness == Brightness.dark;
    final text = _textTheme(scheme.onSurface, crew.textSecondary);

    const pill = StadiumBorder();
    const buttonSize = Size(64, CrewShape.minTouch);
    const buttonPadding = EdgeInsets.symmetric(horizontal: 20);

    final disabledFg = isDark ? const Color(0xFF8D93A3) : const Color(0xFF6B7183);
    final disabledBg = isDark ? const Color(0x12FFFFFF) : const Color(0x12141E32);
    final tonalBg = isDark ? const Color(0x17FFFFFF) : const Color(0xB3FFFFFF);

    OutlineInputBorder inputBorder(Color color, [double width = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(CrewShape.field),
          borderSide: BorderSide(color: color, width: width),
        );

    RoundedRectangleBorder rounded(double radius, Color border) => RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: border),
        );

    WidgetStateProperty<TextStyle?> navLabel() => WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? text.labelSmall!.copyWith(color: crew.link, fontWeight: FontWeight.w700)
              : text.labelSmall!.copyWith(color: crew.textSecondary),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      textTheme: text,
      scaffoldBackgroundColor: crew.backdrop,
      canvasColor: crew.backdrop,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      extensions: <ThemeExtension<dynamic>>[crew],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: crew.glassPanel,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: rounded(CrewShape.panel, crew.glassPanelBorder),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          disabledBackgroundColor: disabledBg,
          disabledForegroundColor: disabledFg,
          minimumSize: buttonSize,
          padding: buttonPadding,
          shape: pill,
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: tonalBg,
          foregroundColor: scheme.onSurface,
          disabledForegroundColor: disabledFg,
          side: BorderSide(color: crew.glassPanelBorder),
          minimumSize: buttonSize,
          padding: buttonPadding,
          shape: pill,
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: crew.link,
          disabledForegroundColor: disabledFg,
          minimumSize: buttonSize,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: pill,
          textStyle: text.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: scheme.onSurface,
          minimumSize: const Size.square(CrewShape.minTouch),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: crew.fieldFill,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: text.bodyLarge!.copyWith(color: crew.textSecondary),
        labelStyle: text.bodyLarge!.copyWith(color: crew.textSecondary),
        helperStyle: text.bodySmall,
        errorStyle: text.bodySmall!.copyWith(color: scheme.error),
        border: inputBorder(crew.fieldBorder),
        enabledBorder: inputBorder(crew.fieldBorder),
        disabledBorder: inputBorder(scheme.outlineVariant),
        focusedBorder: inputBorder(crew.link, 2),
        errorBorder: inputBorder(scheme.error, 2),
        focusedErrorBorder: inputBorder(scheme.error, 2),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: tonalBg,
        selectedColor: scheme.secondaryContainer,
        side: BorderSide(color: crew.glassPanelBorder),
        shape: pill,
        labelStyle: text.labelMedium!.copyWith(color: scheme.onSurface),
        secondaryLabelStyle: text.labelMedium!.copyWith(color: scheme.onSecondaryContainer),
        checkmarkColor: scheme.onSecondaryContainer,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? scheme.secondaryContainer : crew.fieldFill,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected)
                ? scheme.onSecondaryContainer
                : crew.textSecondary,
          ),
          side: WidgetStatePropertyAll(BorderSide(color: crew.glassPanelBorder)),
          shape: const WidgetStatePropertyAll(pill),
          textStyle: WidgetStatePropertyAll(text.labelMedium),
          minimumSize: const WidgetStatePropertyAll(buttonSize),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        side: BorderSide(color: scheme.outline, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      // Dialog, sheet e menu usano il fondo "solid": il blur non si può
      // impostare dal tema, lo aggiungono i widget CrewGlass.
      dialogTheme: DialogThemeData(
        backgroundColor: crew.glassSolid,
        elevation: 0,
        shape: rounded(CrewShape.overlay, crew.glassOverlayBorder),
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: crew.glassSolid,
        modalBackgroundColor: crew.glassSolid,
        elevation: 0,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(CrewShape.overlay)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: crew.glassSolid,
        elevation: 0,
        shape: rounded(CrewShape.overlay, crew.glassOverlayBorder),
        textStyle: text.bodyMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: text.bodyMedium!.copyWith(color: scheme.onInverseSurface),
        actionTextColor: scheme.inversePrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(CrewShape.field)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: crew.glassOverlay,
        elevation: 0,
        indicatorColor: scheme.secondaryContainer,
        indicatorShape: pill,
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            color: s.contains(WidgetState.selected) ? crew.link : crew.textSecondary,
          ),
        ),
        labelTextStyle: navLabel(),
      ),
      navigationDrawerTheme: NavigationDrawerThemeData(
        backgroundColor: crew.glassSolid,
        elevation: 0,
        indicatorColor: scheme.secondaryContainer,
        indicatorShape: pill,
        labelTextStyle: WidgetStatePropertyAll(text.labelLarge),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: crew.textSecondary,
        titleTextStyle: text.titleMedium,
        subtitleTextStyle: text.bodySmall,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 1, space: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: crew.link),
    );
  }
}
