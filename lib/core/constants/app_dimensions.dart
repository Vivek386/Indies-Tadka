/// Indies Tadka — Dimensions, Spacing & Sizing Constants
///
/// Single source of truth for all spacing, radius,
/// icon sizes, and layout values.
///
/// Rule: Never hardcode numbers in widgets.
///   ❌  SizedBox(height: 16)
///   ✅  SizedBox(height: AppDimensions.md)
library;

abstract class AppDimensions {
  AppDimensions._();

  // ─────────────────────────────────────────────
  // 📐 SPACING SCALE
  // Base unit = 4px. Everything is a multiple of 4.
  // This keeps UI consistent and aligned.
  // ─────────────────────────────────────────────

  static const double xs = 4.0; // tiny gaps, icon padding
  static const double sm = 8.0; // small gaps, inner padding
  static const double md = 16.0; // default padding/margin
  static const double lg = 24.0; // section spacing
  static const double xl = 32.0; // large section gaps
  static const double xxl = 48.0; // hero sections, screen padding
  static const double x3l = 64.0; // splash, onboarding large gaps

  // ─────────────────────────────────────────────
  // 📦 BORDER RADIUS
  // ─────────────────────────────────────────────

  static const double radiusXs = 4.0; // subtle rounding (chips)
  static const double radiusSm = 8.0; // small cards, tags
  static const double radiusMd = 12.0; // input fields, buttons
  static const double radiusLg = 16.0; // cards, sheets
  static const double radiusXl = 24.0; // bottom sheets, modals
  static const double radiusFull = 999.0; // pills, avatars, FAB

  // ─────────────────────────────────────────────
  // 🖼️ ICON SIZES
  // ─────────────────────────────────────────────

  static const double iconXs = 14.0; // inline icons, badges
  static const double iconSm = 18.0; // small action icons
  static const double iconMd = 24.0; // default icon size
  static const double iconLg = 32.0; // feature icons
  static const double iconXl = 48.0; // empty state icons
  static const double iconX2l = 64.0; // onboarding icons

  // ─────────────────────────────────────────────
  // 👤 AVATAR SIZES
  // ─────────────────────────────────────────────

  static const double avatarXs = 24.0; // comment list
  static const double avatarSm = 32.0; // recipe card author
  static const double avatarMd = 40.0; // feed, chat list
  static const double avatarLg = 56.0; // profile header
  static const double avatarXl = 80.0; // profile screen

  // ─────────────────────────────────────────────
  // 📱 LAYOUT
  // ─────────────────────────────────────────────

  /// Horizontal padding applied to most screens
  static const double screenPadding = md;

  /// Max content width (useful for tablets later)
  static const double maxContentWidth = 480.0;

  /// Bottom nav height
  static const double bottomNavHeight = 60.0;

  /// AppBar height
  static const double appBarHeight = 56.0;

  /// Floating action button size
  static const double fabSize = 56.0;

  // ─────────────────────────────────────────────
  // 🃏 CARD DIMENSIONS
  // ─────────────────────────────────────────────

  /// Recipe card in feed — height
  static const double recipeCardHeight = 280.0;

  /// Recipe card image section height
  static const double recipeCardImageHeight = 180.0;

  /// Story circle size (like Instagram stories)
  static const double storySize = 64.0;

  /// Heritage recipe card height
  static const double heritageCardHeight = 200.0;

  // ─────────────────────────────────────────────
  // ✏️ INPUT & BUTTON
  // ─────────────────────────────────────────────

  /// Default button height
  static const double buttonHeight = 52.0;

  /// Small button height
  static const double buttonHeightSm = 40.0;

  /// Default input field height
  static const double inputHeight = 52.0;

  // ─────────────────────────────────────────────
  // 🌊 ELEVATION / SHADOWS
  // ─────────────────────────────────────────────

  static const double elevationNone = 0.0;
  static const double elevationSm = 2.0;
  static const double elevationMd = 4.0;
  static const double elevationLg = 8.0;
  static const double elevationXl = 16.0;
}
