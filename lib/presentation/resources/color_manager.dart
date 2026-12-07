import 'package:flutter/material.dart';

/// Design tokens for Mizan (ميزان) based on Figma Design System
class ColorManager {
  // --- Brand & Primary Colors ---
  /// Primary Terracotta color (#C57B57)
  static const Color primary = Color(0xFFC57B57);

  /// Dark Terracotta (#A8623B)
  static const Color darkPrimary = Color(0xFFA8623B);

  /// Light Terracotta / Chip background (#FAF0EC)
  static const Color lightPrimary = Color(0xFFFAF0EC);

  /// Secondary Accent - Warm Gold / Amber (#D1A153)
  static const Color secondary = Color(0xFFD1A153);

  /// Dark Gold (#C29A4E)
  static const Color darkSecondary = Color(0xFFC29A4E);

  /// Light Gold / Warning container (#FAF3E3)
  static const Color lightSecondary = Color(0xFFFAF3E3);

  /// Deep Heritage Green from branding & splash (#1C4A38)
  static const Color brandGreen = Color(0xFF1C4A38);

  // --- Background & Surface Colors ---
  /// Main app background - Warm Cream White (#FCFAF7)
  static const Color background = Color(0xFFFCFAF7);

  /// Card & Sheet background (#FFFFFF)
  static const Color surface = Color(0xFFFFFFFF);

  /// Surface Variant / Field fill (#F6F2EB)
  static const Color surfaceVariant = Color(0xFFF6F2EB);

  /// Secondary warm background (#F0EAE1)
  static const Color surfaceMuted = Color(0xFFF0EAE1);

  // --- Neutral & Borders ---
  /// Neutral light border / divider (#EBE6DF)
  static const Color border = Color(0xFFEBE6DF);

  /// Neutral border darker / input stroke (#E5DCD0)
  static const Color borderDark = Color(0xFFE5DCD0);

  /// Divider color (#EBE6DF)
  static const Color divider = Color(0xFFEBE6DF);

  // --- Text Colors ---
  /// Primary text - Deep Charcoal Umber (#1C1816)
  static const Color textPrimary = Color(0xFF1C1816);

  /// Secondary text - Muted Brownish Grey (#6C6360)
  static const Color textSecondary = Color(0xFF6C6360);

  /// Tertiary / Hint text (#9C938E)
  static const Color textTertiary = Color(0xFF9C938E);

  /// Subtle text / timestamp (#7D6E65)
  static const Color textSubtle = Color(0xFF7D6E65);

  /// White text (#FFFFFF)
  static const Color white = Color(0xFFFFFFFF);

  /// Pure Black (#000000)
  static const Color black = Color(0xFF000000);

  // --- Semantic & Status Colors ---
  /// Success / Income / In-flow (#2D5C43)
  static const Color success = Color(0xFF2D5C43);

  /// Success Light container (#EBF3EC)
  static const Color successContainer = Color(0xFFEBF3EC);

  /// Error / Expense / Out-flow (#9B3A2C)
  static const Color error = Color(0xFF9B3A2C);

  static const Color lightError = Color(0xFFF7ECE9);

  /// Error Light container (#F7ECE9)
  static const Color errorContainer = Color(0xFFF7ECE9);

  /// Warning color (#D1A153)
  static const Color warning = Color(0xFFD1A153);

  /// Warning Light container (#FAF3E3)
  static const Color warningContainer = Color(0xFFFAF3E3);

  /// Info / Tag background (#EAE2F8)
  static const Color infoContainer = Color(0xFFEAE2F8);

  // --- Dark Theme Palette ---
  static const Color darkBackground = Color(0xFF161312);
  static const Color darkSurface = Color(0xFF25201E);
  static const Color darkSurfaceVariant = Color(0xFF332D2A);
  static const Color darkBorder = Color(0xFF3E3632);
  static const Color darkTextPrimary = Color(0xFFFAF7F5);
  static const Color darkTextSecondary = Color(0xFFB8ADA8);

  // --- Compatibility Aliases ---
  static const Color grey = textSecondary;
  static const Color darkGrey = textPrimary;
  static const Color lightGrey = textTertiary;
  static const Color grey1 = Color(0xFF707070);
  static const Color grey2 = Color(0xFF797979);

  // --- Gradients from Figma ---
  /// Signature Mizan Terracotta-to-Gold linear gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerRight,
    end: Alignment.centerLeft,
    colors: <Color>[Color(0xFFA8623B), Color(0xFFD1A153), Color(0xFFC57B57)],
    stops: <double>[0.0, 0.5, 1.0],
  );

  /// Splash screen warm cream gradient
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[Color(0xFFF9F5EC), Color(0xFFF3EBDA), Color(0xFFEEE1C2)],
  );

  /// Brand Dark Green to Gold gradient
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[Color(0xFF1C4A38), Color(0xFFC29A4E)],
  );

  /// Radial glow for onboarding illustrations
  static const RadialGradient heroRadialGlow = RadialGradient(
    center: Alignment.center,
    radius: 0.8,
    colors: <Color>[
      Color(0x26D1A153), // 15% opacity Gold
      Color(0x00FCFAF7),
    ],
  );

  // --- Splash Screen Specific Tokens ---
  /// Splash background wave 1 - 50% opacity (#E8DEC5)
  static const Color splashWave1 = Color(0x80E8DEC5);

  /// Splash background wave 2 - 60% opacity (#DFD2B4)
  static const Color splashWave2 = Color(0x99DFD2B4);

  /// Splash progress track background - 10% opacity Brand Green
  static const Color splashTrack = Color(0x1A1C4A38);

  /// Home indicator bar color - 20% opacity
  static const Color homeIndicator = Color(0x331C1816);

  // --- Transparent ---
  static const Color transparent = Colors.transparent;

  // --- Voice Note ---
  static const Color voiceNotePurple = Color(0xFF5E48B8);
  static const Color voiceNoteContainer = Color(0xFFF0EDFC);

  // --- Transaction Type ---
  static const Color transactionTypeBg = Color(0xFFEEF2FF);
  static const Color transactionTypeText = Color(0xFF4F46E5);

  // --- Error / Warning / Success variants ---
  static const Color errorRedVariant = Color(0xFFE53935);
  static const Color warningBg = Color(0xFFFFF9EE);
  static const Color warningBorder = Color(0xFFE8D8B7);
  static const Color successBg = Color(0xFFEBF3EC);

  // --- Shadows ---
  static const Color shadowLight = Color(0x06000000);
  static const Color shadowMedium = Color(0x0A000000);
  static const Color shadowDark = Color(0x1A000000);
  static const Color shadowWarm = Color(0x061C1816);

  // ── auto-extracted by mizan_refactor ──
  static const Color cFFD97706 = Color(0xFFD97706);
  static const Color cFFFEF3C7 = Color(0xFFFEF3C7);
  static const Color cFFFDE68A = Color(0xFFFDE68A);
  static const Color cFFD49E58 = Color(0xFFD49E58);
  static const Color cFFCD9160 = Color(0xFFCD9160);
  static const Color cFFA25E3B = Color(0xFFA25E3B);
  static const Color cFF8B4725 = Color(0xFF8B4725);
  static const Color cFF35684E = Color(0xFF35684E);
  static const Color cFF24543C = Color(0xFF24543C);
  static const Color cFF163C2A = Color(0xFF163C2A);
  static const Color cFF90DFC6 = Color(0xFF90DFC6);
  static const Color c33C57B57 = Color(0x33C57B57);
  static const Color cFFE6EEF8 = Color(0xFFE6EEF8);
  static const Color cFF5B3F8A = Color(0xFF5B3F8A);
  static const Color cFF9E7226 = Color(0xFF9E7226);
  static const Color cFF2B5B84 = Color(0xFF2B5B84);
  static const Color c081C1816 = Color(0x081C1816);
  static const Color c28A8623B = Color(0x28A8623B);
  static const Color c18000000 = Color(0x18000000);
  static const Color c0C1C1816 = Color(0x0C1C1816);
  static const Color cFFBA704F = Color(0xFFBA704F);
  static const Color cFFD6A75D = Color(0xFFD6A75D);
  static const Color c28C57B57 = Color(0x28C57B57);
  static const Color cFF4A3E36 = Color(0xFF4A3E36);
  static const Color c181C1816 = Color(0x181C1816);
  static const Color c0E000000 = Color(0x0E000000);
  static const Color cFFE41E3F = Color(0xFFE41E3F);
  static const Color cFFE2FDE6 = Color(0xFFE2FDE6);
  static const Color cFFFFD4C8 = Color(0xFFFFD4C8);
  static const Color c38C57B57 = Color(0x38C57B57);
  static const Color c2AC57B57 = Color(0x2AC57B57);
  static const Color c0A1C1816 = Color(0x0A1C1816);
  static const Color c332D5C43 = Color(0x332D5C43);
  static const Color c339B3A2C = Color(0x339B3A2C);
  static const Color c33D1A153 = Color(0x33D1A153);
  static const Color cFFD4865E = Color(0xFFD4865E);
  static const Color c0DC57B57 = Color(0x0DC57B57);
  static const Color c1FC57B57 = Color(0x1FC57B57);
}
