import 'package:flutter/material.dart';

/// Static color palette tokens for the Casa Crew Glass design system (dark-first).
class CrewPalette {
  const CrewPalette._();

  // ── Canvas & Surfaces ─────────────────────────────────────────────────────
  static const Color background = Color(0xFF101217);
  static const Color surface = Color(0xFF14161B);
  static const Color surfaceCard = Color(0xFF191C23);
  static const Color surfaceSolid = Color(0xFF272D37);
  static const Color surfaceInput = Color(0x8C0A0D14); // rgba(10,13,20,.55)

  static const Color glassPanelBase = Color(0x6B181D27); // rgba(24,29,39,.42)
  static const Color glassOverlayBase = Color(0xC2181D27); // rgba(24,29,39,.76)
  static const Color glassAssistantBase = Color(0x1AFFFFFF); // rgba(255,255,255,.10)

  // ── Ambient Radial Glows ──────────────────────────────────────────────────
  static const Color glowPrimary = Color(0x570066FF); // rgba(0,102,255,.34)
  static const Color glowSecondary = Color(0x42B32B45); // rgba(179,43,69,.26)

  // ── Brand & Accents ───────────────────────────────────────────────────────
  static const Color primary = Color(0xFF0066FF);
  static const Color primaryGlow = Color(0x4D0066FF); // rgba(0,102,255,.30)
  static const Color primaryTint = Color(0x470066FF); // rgba(0,102,255,.28)
  static const Color accent = Color(0xFF8AB4FF);
  static const Color accentHover = Color(0xFFB4CEFF);
  static const Color accentTint = Color(0x248AB4FF); // rgba(138,180,255,.14)
  static const Color accentBorder = Color(0x478AB4FF); // rgba(138,180,255,.28)
  static const Color accentFocusGlow = Color(0x2E8AB4FF); // rgba(138,180,255,.18)

  // ── Text ──────────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFF5F6F9);
  static const Color textBody = Color(0xFFD7DAE3);
  static const Color textMuted = Color(0xFFC3C8D4);
  static const Color textNav = Color(0xFFD1D5DF);
  static const Color textSecondary = Color(0xFFAEB3C1);
  static const Color textDisabled = Color(0xFF8D93A3);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFFF9C9C);

  // ── Borders ───────────────────────────────────────────────────────────────
  static const Color borderSubtle = Color(0x1AFFFFFF); // 10%
  static const Color borderDefault = Color(0x1FFFFFFF); // 12%
  static const Color borderSolid = Color(0x24FFFFFF); // 14%
  static const Color borderInteractive = Color(0x29FFFFFF); // 16%
  static const Color borderGlass = Color(0x2EFFFFFF); // 18%
  static const Color borderInput = Color(0x33FFFFFF); // 20%
  static const Color borderOverlay = Color(0x38FFFFFF); // 22%
  static const Color borderDisabled = Color(0x14FFFFFF); // 8%
  static const Color borderError = Color(0x99FF8A8A); // rgba(255,138,138,.6)

  // ── Interactive Fills ─────────────────────────────────────────────────────
  static const Color fillSubtle = Color(0x0FFFFFFF); // 6%
  static const Color fillDisabled = Color(0x12FFFFFF); // 7%
  static const Color fillIcon = Color(0x14FFFFFF); // 8%
  static const Color fillSecondary = Color(0x17FFFFFF); // 9%
  static const Color fillActive = Color(0x24FFFFFF); // 14%
  static const Color chipSelectedBg = Color(0x4D0066FF); // rgba(0,102,255,.30)
  static const Color chipSelectedBorder = Color(0x998AB4FF); // rgba(138,180,255,.6)
  static const Color chipSelectedText = Color(0xFFD6E4FF);

  // ── Semantic / Status ─────────────────────────────────────────────────────
  static const Color successText = Color(0xFF9BE3B8);
  static const Color successBg = Color(0x292EA064); // rgba(46,160,100,.16)
  static const Color successBorder = Color(0x479BE3B8); // rgba(155,227,184,.28)

  static const Color warningText = Color(0xFFFFD48A);
  static const Color warningBg = Color(0x29E3A43B); // rgba(227,164,59,.16)
  static const Color warningBorder = Color(0x47FFD48A); // rgba(255,212,138,.28)

  static const Color infoText = Color(0xFFA9CBFF);
  static const Color infoBg = Color(0x2E0066FF); // rgba(0,102,255,.18)
  static const Color infoBorder = Color(0x4DA9CBFF); // rgba(169,203,255,.30)

  static const Color neutralText = Color(0xFFCDD1DB);
  static const Color neutralBg = Color(0x14FFFFFF); // rgba(255,255,255,.08)
  static const Color neutralBorder = Color(0x2EFFFFFF); // rgba(255,255,255,.18)

  static const Color errorText = Color(0xFFFFB0B0);
  static const Color errorBg = Color(0x2EE52529); // rgba(229,37,41,.18)
  static const Color errorBorder = Color(0x4DFFB0B0); // rgba(255,176,176,.30)

  // ── Utilities ─────────────────────────────────────────────────────────────
  static const Color transparent = Colors.transparent;
}
