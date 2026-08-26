# Open questions

Do not answer these in code until the user decides.

## Product

- What is MVP vs later (feed vs AI Chef vs map vs cook-off)?
- Public social network vs private/family circles?
- Guest browse without account?
- Content language(s)? Hindi/English mix?
- Who owns AI-generated recipes?
- Cook-off rules and judging?

## Auth

- Email/phone/OTP/social?
- FastAPI sessions vs JWT vs Firebase Auth?
- Where is onboarding-complete stored (Hive vs SharedPreferences)?

## Backend / data

- Postgres vs other? Who hosts FastAPI?
- Recipe schema (ingredients, steps, media, nutrition)?
- Lineage storage: parent pointer vs materialized tree? (UI is a **fork tree** — Confirmed)
- Search: Postgres FTS vs dedicated search?

## Media & maps

- Cloudinary vs backend upload?
- Map tiles and offline?
- Video required or photos-only for MVP?

## Chat

- Firebase vs FastAPI+websocket vs neither for MVP?

## Client

- `app_strings.dart` vs later i18n?
- Exact Freezed / json_serializable **versions** and `build_runner` setup (pins **Open**).
- Deep-link URI scheme (`indiesTadka://` was an example).

## Settled (removed from open)

- Folder structure: **feature-first + Clean Architecture**.
- State: **flutter_bloc**, not Riverpod/GetX/Provider.
- Navigation: **GoRouter** `go`/`push`/`pop` + `ShellRoute`.
- Theme: **`ThemeCubit`**.
