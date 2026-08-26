# Product requirements

Scope is **not** a signed PRD. Split by evidence.

## Confirmed (architecture + later chat)

- App name **Indies Tadka**.
- Bottom navigation: Home, Discover, Create, Map, Profile.
- Create tab visually distinct (saffron rounded square, Instagram-like `+`).
- Feature modules: **auth, feed, recipe, ai_chef, taste_map, community, heritage, profile, search**.
- Recipes: create, view, **fork**, lineage **tree**.
- Heritage: “Dadi’s recipe” + **voice input**.
- Community: **groups**, chat, cook-offs.
- Feed widgets named in plan: recipe card, story row, category chips.
- AI Chef: cuisine selector + generated recipe card.
- Taste Map: India map widget + region recipe sheet.
- Backend **FastAPI**. Core files still due: `app_strings.dart`, `dio_client.dart`, `app_theme.dart`.
- Scaffolding next: dimensions (done), then screens so routing compiles.

## Implemented (treat as product copy / IA unless user changes)

- Splash brand + tagline; delay then onboarding.
- Onboarding: 3 pages (share recipes, Taste Map, AI Chef); Skip / Get Started → `/login`.
- Route map in `AppRouter` (feature names):

| Path | Implied feature |
| --- | --- |
| `/`, `/onboarding`, `/login`, `/signup` | Entry / auth |
| `/feed`, `/search`, `/create`, `/map`, `/profile` | Main tabs |
| `/recipe/:id`, `/recipe/:id/lineage` | Recipe + lineage |
| `/ai-chef` | AI Chef |
| `/heritage` | Heritage recipes |
| `/community`, `/chat/:id` | Community / chat |
| `/cookoff` | Cook-off |
| `/settings` | Settings |

## Proposed (comments / colors / dimensions — not built)

- Instagram-like **stories** (`storySize`).
- Heritage as “Dadi’s Recipe” antique-gold treatment.
- AI-generated content visually distinct (purple).
- Cook-off / competitions (energetic red-orange).
- Taste Map **five regions:** North, South, East, West, Central.
- Recipe cards in a feed; image + author avatar.
- Fusion recipes: remix two cuisines, then cook / rate / share.
- Pagination shared model.
- Social login button (auth widget named; providers **Open**).

## Not requirements (do not implement as committed)

- Anything not listed above (payments, multi-language, web, etc.) is **Open** unless the user adds it.
