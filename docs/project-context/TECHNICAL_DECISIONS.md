# Technical decisions

## Confirmed — keep

| Decision | Why |
| --- | --- |
| Clean Architecture + feature-first | Scale: feed, AI, maps, community, recipes |
| **flutter_bloc** (Bloc + Cubit) | User override 2026-08-27: Bloc, not Riverpod |
| GoRouter + ShellRoute | Deep links, nested tabs, single `redirect` |
| `go` vs `push` vs `pop` | Tabs vs stack vs back |
| Freezed models | Immutable + `copyWith` |
| Dio + interceptors | Logging, token refresh |
| dartz `Either` | Failures without try/catch in domain |
| Hive | Offline-first recipe cache |
| `IT*` shared widgets | Brand prefix |
| `AppColors` / `AppDimensions` | No magic layout numbers |
| FastAPI + Dio client | HTTP backend |
| Default unmatched tab → index 0 | Current `ITBottomNav` |
| Theme | `ThemeCubit` + `AppTheme` |

## Rejected

| Rejected | Why |
| --- | --- |
| App-scale `Navigator.push` + constructor params | Breaks deep links; messy at scale |
| `PageView`/`IndexedStack` + `_currentIndex` as source of truth | Replaced by `ShellRoute` + location |
| **Riverpod** as app state | User chose flutter_bloc |
| GetX / Provider | Not selected |

## Still Open (do not invent)

JWT vs session; Firebase Auth vs FastAPI-only; exact deep-link scheme; Freezed/`build_runner` pins.

## Incomplete wiring

See `KNOWN_ISSUES.md`.
