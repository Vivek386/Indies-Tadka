# Architecture

## Confirmed target

Clean Architecture (presentation / domain / data) **and** feature-first folders.

```
lib/
  main.dart
  app.dart                    # root: ThemeCubit, theme, router
  core/                       # shared across features
    constants/                # app_colors, app_strings, app_dimensions, api_endpoints
    theme/                    # app_theme, text_styles, app_icons
    router/                   # app_router, route_names
    network/                  # dio_client, api_interceptor, network_info
    storage/                  # local_storage (Hive/prefs), secure_storage
    error/                    # exceptions, failures, error_handler
    utils/                    # validators, formatters, extensions, logger
  shared/
    widgets/                  # it_button, it_text_field, it_loader, it_snackbar,
                              # it_avatar, it_image, it_bottom_nav
    models/                   # e.g. pagination_model
    cubit/                    # shared cubits e.g. connectivity
  features/
    auth/       data|domain|presentation   # splash, onboarding, login, signup
    feed/
    recipe/     # detail, create, lineage (fork tree)
    ai_chef/
    taste_map/
    community/  # groups, chat, cook-off
    heritage/   # Dadi's recipe, voice input
    profile/
    search/
test/ unit|widget|integration
assets/ images|icons|animations|fonts
```

Each feature: `data/` (datasources, models, repository impl) · `domain/` (entities, repository contracts, use cases) · `presentation/` (bloc/cubit, screens, widgets).

**Auth domain use cases named in plan:** login, signup, logout.

## Implemented today

Feature-first presentation screens exist for auth, feed, search, create, taste map, profile, recipe detail. Domain/data layers are still empty. Splash always → onboarding. Login/signup `go` to `/feed` without credentials.

## Navigation (Confirmed)

`GoRouter` in `AppRouter`. `redirect` = global auth guard (stub `null` today).

| Group | Paths | Shell |
| --- | --- | --- |
| Standalone | `/` splash, `/onboarding`, `/login`, `/signup` | No bottom nav |
| Tabs | `/feed` `/search` `/create` `/map` `/profile` | `ShellRoute` → `ITBottomNav` |
| Push | `/recipe/:id`, `/recipe/:id/lineage`, `/ai-chef`, `/heritage`, `/community`, `/chat/:id`, `/cookoff` (+ `/settings` in current router) | Bottom nav hidden |

`context.go` = tab replace. `context.push` = stack. `context.pop` = back. Deep link example from chat: `indiesTadka://recipe/123` (scheme not finalized).

## Stack

| Layer | Confirmed choice |
| --- | --- |
| State | flutter_bloc (Bloc + Cubit) |
| HTTP | Dio, PrettyDioLogger, interceptors |
| Errors | dartz `Either`; `core/error/` |
| Models | Freezed + json_serializable |
| Local | Hive (recipe cache); secure storage for secrets |
| Maps | flutter_map |
| Media | image_picker, video_player, Cloudinary |
| Chat/push | firebase_core, firebase_messaging (not Auth) |
| Connectivity | connectivity_plus → shared cubit (not a providers folder) |

**Backend:** FastAPI. **Open:** host, DB, OpenAPI.

**Missing from tree vs chat checklist:** `api_endpoints.dart`, `dio_client.dart`, `text_styles.dart`, domain/data layers, most of `core/network|storage|error`.
