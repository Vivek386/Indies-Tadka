import 'package:flutter/material.dart';

/// Indies Tadka — Color System
///
/// Palette philosophy:
///   Rooted in the Indian kitchen — saffron flame, turmeric warmth,
///   charcoal smoke, and the cool relief of fresh mint chutney.
///   Dark & light modes both feel alive, not just inverted.
///
/// Usage:
///   AppColors.saffron          → primary brand color
///   AppColors.turmeric         → accent / highlights
///   AppColors.charcoalSmoke    → dark backgrounds
///   AppColors.creamPaper       → light backgrounds
///   Theme-aware → use AppColors.surface(context) helpers

abstract class AppColors {
  AppColors._();

  // ─────────────────────────────────────────────
  // 🌶️  BRAND — Core Identity
  // ─────────────────────────────────────────────

  /// Primary brand color — saffron flame
  /// Used for: primary buttons, active nav, key CTAs
  static const Color saffron = Color(0xFFE8500A);

  /// Deeper saffron — pressed states, gradients
  static const Color saffronDeep = Color(0xFFC43D00);

  /// Light saffron — chips, tags, highlights on dark bg
  static const Color saffronLight = Color(0xFFFF7A3C);

  /// Turmeric gold — secondary accent
  /// Used for: badges, ratings, heritage tags, cook-off banners
  static const Color turmeric = Color(0xFFF5A623);

  /// Deep turmeric — icon fills, active indicators
  static const Color turmericDeep = Color(0xFFD4891A);

  /// Soft turmeric — background tints, shimmer base
  static const Color turmericSoft = Color(0xFFFFF0CC);

  // ─────────────────────────────────────────────
  // 🍃  ACCENT — Supporting Palette
  // ─────────────────────────────────────────────

  /// Mint chutney — success states, fresh/healthy tags
  static const Color mintChutney = Color(0xFF2ECC71);

  /// Deep mint — success icons, confirmed states
  static const Color mintChutneyDeep = Color(0xFF27AE60);

  /// Kokum pink — error states, delete actions, alerts
  static const Color kokumPink = Color(0xFFE74C3C);

  /// Soft kokum — error backgrounds, warning tints
  static const Color kokumSoft = Color(0xFFFFECEB);

  /// Indigo spice — info states, links, tags
  static const Color indigoSpice = Color(0xFF5B6CF8);

  /// Soft indigo — info backgrounds
  static const Color indigoSoft = Color(0xFFEEF0FF);

  // ─────────────────────────────────────────────
  // 🪵  NEUTRALS — Light Mode
  // ─────────────────────────────────────────────

  /// Cream paper — primary light background (not pure white)
  /// Feels like old recipe paper, warm and inviting
  static const Color creamPaper = Color(0xFFFFF8F0);

  /// Warm white — card surfaces on light bg
  static const Color warmWhite = Color(0xFFFFFFFF);

  /// Pale sand — subtle section dividers, input fills
  static const Color paleSand = Color(0xFFF5EFE6);

  /// Warm grey 100 — borders, dividers
  static const Color warmGrey100 = Color(0xFFEDE8E0);

  /// Warm grey 200 — disabled states, placeholders
  static const Color warmGrey200 = Color(0xFFD4CFC6);

  /// Warm grey 400 — secondary text, subtitles
  static const Color warmGrey400 = Color(0xFF9E9890);

  /// Warm grey 600 — body text on light bg
  static const Color warmGrey600 = Color(0xFF6B6560);

  // ─────────────────────────────────────────────
  // 🪨  NEUTRALS — Dark Mode
  // ─────────────────────────────────────────────

  /// Charcoal smoke — primary dark background
  /// Like the inside of a clay tandoor — deep, warm dark
  static const Color charcoalSmoke = Color(0xFF141210);

  /// Charcoal 800 — card surfaces on dark bg
  static const Color charcoal800 = Color(0xFF1E1B18);

  /// Charcoal 700 — elevated cards, bottom sheets
  static const Color charcoal700 = Color(0xFF2A2520);

  /// Charcoal 600 — borders, dividers on dark bg
  static const Color charcoal600 = Color(0xFF3A3530);

  /// Charcoal 400 — disabled states on dark bg
  static const Color charcoal400 = Color(0xFF5A5550);

  /// Ash grey — secondary text on dark bg
  static const Color ashGrey = Color(0xFF9A9590);

  /// Off white — primary text on dark bg
  static const Color offWhite = Color(0xFFF5F0EA);

  // ─────────────────────────────────────────────
  // 🌅  GRADIENTS
  // ─────────────────────────────────────────────

  /// Hero card gradient — saffron flame to deep orange
  static const LinearGradient saffronFlame = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [saffronLight, saffronDeep],
  );

  /// Turmeric sunrise — warm card headers, banners
  static const LinearGradient turmericSunrise = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [turmeric, saffron],
  );

  /// Dark scrim — overlay on recipe images (bottom fade)
  static const LinearGradient darkScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xCC000000)],
  );

  /// Heritage gold — special gradient for Heritage recipes
  static const LinearGradient heritageGold = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD4A017), Color(0xFF8B6914)],
  );

  /// AI Chef gradient — futuristic purple-indigo for AI features
  static const LinearGradient aiChefGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7B6CF8), Color(0xFF5B4CF8)],
  );

  // ─────────────────────────────────────────────
  // 🏷️  SEMANTIC — Functional Colors
  // ─────────────────────────────────────────────

  static const Color success = mintChutney;
  static const Color successBg = Color(0xFFE8F8F0);

  static const Color error = kokumPink;
  static const Color errorBg = kokumSoft;

  static const Color warning = turmeric;
  static const Color warningBg = turmericSoft;

  static const Color info = indigoSpice;
  static const Color infoBg = indigoSoft;

  // ─────────────────────────────────────────────
  // 🏮  FEATURE-SPECIFIC COLORS
  // ─────────────────────────────────────────────

  /// Heritage mode — antique gold, for "Dadi's Recipe" features
  static const Color heritageGoldSolid = Color(0xFFD4A017);
  static const Color heritageBg = Color(0xFFFFF8E7);
  static const Color heritageBorder = Color(0xFFE8CC80);

  /// AI Chef — purple tint for AI-generated content
  static const Color aiPrimary = Color(0xFF7B6CF8);
  static const Color aiSoft = Color(0xFFF0EEFF);

  /// Cook-off / competitions — energetic red-orange
  static const Color cookOff = Color(0xFFFF4444);
  static const Color cookOffBg = Color(0xFFFFEEEE);

  /// Taste Map regions — distinct but harmonious
  static const Color regionNorth = Color(0xFFE8500A);   // Saffron
  static const Color regionSouth = Color(0xFF2ECC71);   // Mint
  static const Color regionEast = Color(0xFF5B6CF8);    // Indigo
  static const Color regionWest = Color(0xFFF5A623);    // Turmeric
  static const Color regionCentral = Color(0xFFE74C3C); // Kokum

  // ─────────────────────────────────────────────
  // 🎨  THEME-AWARE HELPERS
  //     Use these in widgets instead of hardcoded colors
  //     so light/dark mode works automatically
  // ─────────────────────────────────────────────

  /// Primary background — creamPaper (light) / charcoalSmoke (dark)
  static Color background(BuildContext context) =>
      _isDark(context) ? charcoalSmoke : creamPaper;

  /// Card surface — warmWhite (light) / charcoal800 (dark)
  static Color surface(BuildContext context) =>
      _isDark(context) ? charcoal800 : warmWhite;

  /// Elevated surface — paleSand (light) / charcoal700 (dark)
  static Color surfaceElevated(BuildContext context) =>
      _isDark(context) ? charcoal700 : paleSand;

  /// Primary text — charcoalSmoke (light) / offWhite (dark)
  static Color textPrimary(BuildContext context) =>
      _isDark(context) ? offWhite : charcoalSmoke;

  /// Secondary text — warmGrey600 (light) / ashGrey (dark)
  static Color textSecondary(BuildContext context) =>
      _isDark(context) ? ashGrey : warmGrey600;

  /// Subtle text — warmGrey400 (light) / charcoal400 (dark)
  static Color textSubtle(BuildContext context) =>
      _isDark(context) ? charcoal400 : warmGrey400;

  /// Border / divider color
  static Color border(BuildContext context) =>
      _isDark(context) ? charcoal600 : warmGrey100;

  /// Icon color — adapts to theme
  static Color icon(BuildContext context) =>
      _isDark(context) ? offWhite : charcoalSmoke;

  /// Input fill — paleSand (light) / charcoal700 (dark)
  static Color inputFill(BuildContext context) =>
      _isDark(context) ? charcoal700 : paleSand;

  // ─────────────────────────────────────────────
  // 🔧  PRIVATE HELPERS
  // ─────────────────────────────────────────────

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;
}