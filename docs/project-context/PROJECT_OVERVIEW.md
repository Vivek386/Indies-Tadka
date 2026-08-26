# Project overview

**Product:** Indies Tadka  
**Repo:** Flutter app `indies_tadka`  
**Purpose (Confirmed from implemented copy):** A social cooking app for Indian home cooks — share family recipes, explore regional food, and use AI to fuse cuisines.

**Tagline (Implemented):** Apna Tadka, Apni Kahani.

## Audience

- **Confirmed:** Home cooks sharing personal recipes (onboarding: dadi’s dal, amma’s biryani, own twists).
- **Assumed:** Indian and diaspora users; English UI for now (no i18n package).

## Pillars (Implemented onboarding)

| # | Theme | Copy intent |
| --- | --- | --- |
| 1 | Share | Upload recipes that have a story |
| 2 | Taste Map | Discover India by region (Kashmiri Wazwan → Kerala Sadya) |
| 3 | AI Chef | Remix two cuisines; cook, rate, share |

## What exists vs not

| Area | Status |
| --- | --- |
| Brand colors, dimensions, `ThemeCubit`, `AppTheme` | Implemented |
| Splash + 3-page onboarding | Implemented (login target missing) |
| `GoRouter` route **constants** for many features | Implemented as paths only |
| Tab shell `ITBottomNav` | Implemented; **no tab screens registered** |
| Auth, feed, API, maps, AI, chat | Not implemented |
| FastAPI backend | Confirmed as intent in chat; **not in this repo** |

## Conversation source

Feature-first tree and GoRouter `go`/`push` are **Confirmed**. State is **flutter_bloc** (user override; Claude had suggested Riverpod).

Details: `ARCHITECTURE.md`, `PRODUCT_REQUIREMENTS.md`, `ROADMAP.md`.
