# Known issues

From current repo + last Claude turns. Not a QA log.

## Blockers for running the intended flow

None for the splash → onboarding → login → tabs path. Login does not call an API.

## Incomplete vs bugs

| Item | Notes |
| --- | --- |
| Auth | UI only; `redirect` still `null` |
| Splash | Always onboarding |
| Recipe/feed data | Hardcoded placeholders |
| `AppLogger` / validators | Empty |
| `freezed` in `dependencies` | Codegen/`build_runner` still not set up |
| Taste Map | Region list, not `flutter_map` yet |

## Conversation

Architecture + GoRouter turns were restored into this knowledge base (2026-08-27). HTML export remains truncated.

## Do not “fix” as product work unless asked

Scaffolding bugs may be fixed when the user asks to make the app run; this knowledge-base task did not change application code.
