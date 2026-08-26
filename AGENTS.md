# Agent instructions — Indies Tadka

1. Read [`PROJECT_CONTEXT.md`](PROJECT_CONTEXT.md) before making significant architectural changes.
2. Use [`docs/project-context/`](docs/project-context/) for product, API, data, UX, navigation, and business-logic depth. Folder tree and Bloc/Clean Architecture live in `ARCHITECTURE.md` and `TECHNICAL_DECISIONS.md`.
3. Do **not** reread the original Claude HTML (or paste new transcripts into git) unless the user asks. Recovered architecture/GoRouter decisions are already in the docs.
4. Do **not** invent requirements, endpoints, or schema. Honor **Confirmed / Implemented / Proposed / Assumed / Open question**.
5. Preserve **Clean Architecture + feature-first + flutter_bloc (Cubit/Bloc) + GoRouter**. Do **not** add Riverpod, GetX, or Provider.
6. New screens/widgets: `lib/features/<feature>/...` or `lib/shared/widgets/` (`IT` prefix). Feature state lives in `presentation/bloc` or `presentation/cubit`. Tabs use `context.go`; stacked flows use `context.push`.
7. When an architectural, product, API, database, or business-logic decision changes, update the relevant `docs/project-context/` file(s) and `PROJECT_CONTEXT.md` if the summary would be wrong.
8. Keep documentation concise. Do not duplicate lists across files.

See [`docs/project-context/CONTEXT_MAINTENANCE.md`](docs/project-context/CONTEXT_MAINTENANCE.md).
