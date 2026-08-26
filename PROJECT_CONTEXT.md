# Indies Tadka — Project Context (read this first)

**Status of this knowledge base:** Distilled from the Claude product/architecture chat plus this Flutter repo. The Desktop HTML export was truncated; the user later supplied the missing architecture/GoRouter turns. **Do not** reread the original HTML unless asked.

---

## What this product is

**Indies Tadka** is a Flutter app for sharing, discovering, forking, and remixing **Indian home recipes**. Tagline (implemented): *Apna Tadka, Apni Kahani*.

Pillars: share family recipes · Taste Map of India · AI Chef fusion · community (groups, chat, cook-offs) · Heritage (“Dadi’s recipe”, including voice input).

**Current build:** Splash → onboarding → login/signup (UI only) → five tabs with placeholder content. Recipe detail is a `push` screen (no bottom nav). No backend.

---

## Target architecture (Confirmed)

**Clean Architecture + feature-first.** Per feature: `data/` → `domain/` → `presentation/`. Shared code in `lib/core/` and `lib/shared/`.

| Concern | Choice | Why |
| --- | --- | --- |
| State | **flutter_bloc** (Bloc + Cubit) | User decision: Bloc, not Riverpod |
| Navigation | **GoRouter** | Tabs via `ShellRoute`; deep links; one `redirect` auth guard |
| Models | Freezed | Immutable `copyWith` |
| HTTP | Dio + interceptors | Token refresh, logging |
| Errors | dartz `Either` | Domain failures vs exceptions |
| Local cache | Hive | Offline-first recipes |
| Secrets | `flutter_secure_storage` | Tokens |
| Backend | FastAPI | Stated; not in this repo |

**Rejected:** `Navigator.push` + `PageView`/`IndexedStack` + `_currentIndex` as the app-scale pattern. **Rejected as app state:** Riverpod, GetX, Provider.

**Repo today:** `ThemeCubit` + `AppTheme`, feature-first screens under `lib/features/`, `ITBottomNav` in `lib/shared/widgets/`. Splash still always goes to onboarding. Login/signup **navigate to feed without auth**.

Canonical folder tree: `docs/project-context/ARCHITECTURE.md`.

---

## Navigation rules (Confirmed)

| Kind | Examples | Nav API | Bottom nav |
| --- | --- | --- | --- |
| Standalone | splash, login, signup, onboarding | `go` / initial route | Hidden |
| Tabs | `/feed` `/search` `/create` `/map` `/profile` | `context.go(...)` | Visible (`ShellRoute` + `ITBottomNav`) |
| Full-screen | recipe detail/lineage, AI Chef, heritage, community, chat, cook-off | `context.push(...)` | Hidden |

- `go` = replace (tab switch). `push` = stack (old `Navigator.push`). `pop` = back.
- Deep links intended: `indiesTadka://recipe/123` (scheme **Proposed** as example; exact scheme **Open**).
- Tab screens: Home, Discover, Create, Map, Profile. Create = primary saffron control.

---

## Features (Confirmed as modules; not all built)

`auth` · `feed` · `recipe` (create, view, **fork**, lineage tree) · `ai_chef` · `taste_map` · `community` (groups, chat, cook-offs) · `heritage` · `profile` · `search`

Shared widgets use **`IT` prefix** (`it_button.dart`, `it_bottom_nav.dart`, …).

---

## Key rules for agents

1. Do **not** invent API/schema fields. Prefer **Open question** over guessing.
2. Preserve **flutter_bloc + Clean Architecture + GoRouter** unless the user changes them.
3. Do **not** introduce Riverpod, GetX, or Provider.
4. Put feature code under `lib/features/<name>/`, shared UI under `lib/shared/`, cross-cutting under `lib/core/`.
5. When a decision changes, update `docs/project-context/` and this file if the summary would be wrong.

---

## Status legend

| Tag | Meaning |
| --- | --- |
| **Confirmed** | User/chat decision |
| **Implemented** | In the repo now |
| **Proposed** | Named in the architecture plan or UI tokens; not a locked spec |
| **Assumed** | Inference only |
| **Open question** | Unanswered |

---

## What to read for which task

| Task | Read |
| --- | --- |
| Architecture / folders / stack | `docs/project-context/ARCHITECTURE.md`, `TECHNICAL_DECISIONS.md` |
| Product / modules | `PRODUCT_REQUIREMENTS.md`, `PROJECT_OVERVIEW.md` |
| Screens / go vs push | `USER_FLOWS.md`, `UI_UX_DECISIONS.md` |
| Domain | `BUSINESS_LOGIC.md` |
| Entities | `DATA_MODEL.md` |
| HTTP | `API_CONTRACTS.md` |
| Packages | `INTEGRATIONS.md` |
| Bugs | `KNOWN_ISSUES.md` |
| Unknowns | `OPEN_QUESTIONS.md` |
| Sequencing | `ROADMAP.md` |
| Doc hygiene | `CONTEXT_MAINTENANCE.md` |
