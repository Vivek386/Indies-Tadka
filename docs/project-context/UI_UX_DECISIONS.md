# UI / UX decisions

## Confirmed (chat)

- Center **Create** tab: saffron rounded square, not a plain icon; Instagram-like primary action.
- Tab labels: Home, Discover, Create, Map, Profile (not the raw route names).
- GoRouter location drives selected tab (no local index state).
- `AppDimensions`: 4px spacing scale; **never hardcode** spacing numbers in widgets.

## Implemented

**Color philosophy:** Indian kitchen — saffron flame, turmeric, charcoal smoke, cream paper, mint chutney; light and dark should feel alive, not inverted. Use `AppColors.*` and theme-aware helpers.

**Brand:** Saffron `#E8500A` primary; splash uses `saffronFlame` gradient; flame icon (`Icons.local_fire_department_rounded`).

**Onboarding:** Full-bleed color pages, large emoji, Skip top-right, wide active page dot, white pill Next / “Get Started”.

**Splash:** Fade + scale logo ~1.2s; min dwell 2.5s.

**Nav chrome:** 0.5px top border on bottom bar; active non-create icons `AppColors.saffron`; create inactive = outlined rounded square, active = filled saffron + white plus.

**Theme (Implemented):** `ThemeCubit` + `app_theme.dart` — light / dark / system. Saffron/gold Indies Tadka theme.

**Shared widgets (Confirmed names, not all built):** `it_button`, `it_text_field`, `it_loader`, `it_snackbar`, `it_avatar`, `it_image` (cached), `it_bottom_nav`.

**Layout tokens:** screen padding 16; max content width 480 (tablet later); recipe card 280 / image 180; bottom nav height 60.

## Proposed (tokens exist, screens do not)

- Heritage gold gradient vs AI purple vs cook-off red
- Regional map colors (N/S/E/W/Central)
- Dark scrim on recipe images
- Story circles 64px

## Naming

- Widget: `ITBottomNav` (“IT” = Indies Tadka)
- Routes: `tasteMap` → path `/map`; AI path `/ai-chef`

## Strings

- **Confirmed location:** `core/constants/app_strings.dart`. Copy still inline in splash/onboarding. i18n **Open**.
