# Business logic

Almost no domain rules are implemented. Do not invent scoring, moderation, or monetization.

## Confirmed

- Active tab = current `GoRouter` location matching tab route prefix; default index `0` (Home/feed) if no match.

## Proposed (from UX copy / TODOs only)

| Topic | Statement | Status |
| --- | --- | --- |
| First-run | New users see onboarding; later skip if already seen | Proposed (storage mechanism Open) |
| Session | Logged-out → login; logged-in → feed | Proposed (`GoRouter.redirect` + `AuthBloc`) |
| Create | Primary action for uploading a recipe | Proposed |
| Fork | Recipes can be forked; lineage is a tree | Confirmed as product intent; rules **Open** |
| AI Chef | Two cuisines → fusion recipe; cook / rate / share | Proposed (onboarding) |
| Lineage | `/recipe/:id/lineage` tree UI | Proposed (route + widget names) |
| Heritage | Family recipes; voice input | Confirmed as module; rules **Open** |
| Cook-off | Competitive cooking events | Proposed (route + color) |
| Map | Recipes discoverable by Indian region | Proposed |

## Assumed (not decided)

- Public vs private recipes
- Follow graph, likes, comments
- Who can enter cook-offs
- AI cost limits / safety
- Content moderation
- Licensing of family recipes

## Open

See `OPEN_QUESTIONS.md`. Until answered, **no** business-rule implementation beyond UI scaffolding.
