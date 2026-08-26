# User flows

## Implemented

### Cold start

1. `/` splash (~2.5s animation)
2. Always `context.go(/onboarding)` (auth/onboarding flags ignored)

### Onboarding

1. Swipe 3 pages (or Next)
2. Skip (pages 1–2) or Get Started (page 3) → `/login`
3. **`/login` has no `GoRoute`** (commented out) → error screen until login exists

### Navigation API (Confirmed)

- Tab change: `context.go(AppRouter.feed)` (etc.)
- Stacked screen: `context.push('/recipe/123')` or `context.push(AppRouter.aiChef)`
- Back: `context.pop()`

### Bottom nav (widget exists; destinations do not)

Tap tab → `context.go(route)`:

| Label | Route constant |
| --- | --- |
| Home | `/feed` |
| Discover | `/search` |
| Create | `/create` |
| Map | `/map` |
| Profile | `/profile` |

Active tab from `GoRouterState.uri` `startsWith` tab route.

## Proposed (comments only)

| User | After splash |
| --- | --- |
| New | `/onboarding` |
| Returning, logged in | `/feed` |
| Logged out | `/login` |

Auth redirect in `GoRouter.redirect` — not written. Use `AuthBloc`.

Deep link (example only): `indiesTadka://recipe/123` → recipe detail. Scheme **Open**.

## Not specified

Signup vs login fields, password reset, create-recipe wizard steps, map interaction, AI Chef wizard, chat, cook-off entry.
