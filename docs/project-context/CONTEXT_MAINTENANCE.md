# Context maintenance

How future agents keep this knowledge base small and true.

## Source of truth

- **Running product** = this git repo.
- **Decisions** = these markdown files, not the Claude HTML on the user’s Desktop.
- Do **not** paste transcripts into docs.

## Status tags

Use **Confirmed / Implemented / Proposed / Assumed / Open question**. Never present a guess as Confirmed.

## When to update

| Change | Update |
| --- | --- |
| New/removed feature or MVP scope | `PRODUCT_REQUIREMENTS.md`, maybe `ROADMAP.md`, `PROJECT_CONTEXT.md` if pillars change |
| Nav / screens / auth flow | `USER_FLOWS.md`, `ARCHITECTURE.md` |
| Domain rules | `BUSINESS_LOGIC.md` |
| Tables / Hive types / IDs | `DATA_MODEL.md` |
| HTTP endpoints | `API_CONTRACTS.md` only (link from elsewhere) |
| Package / layering / auth mechanism | `TECHNICAL_DECISIONS.md`, `ARCHITECTURE.md`, `INTEGRATIONS.md` |
| Visual system | `UI_UX_DECISIONS.md` |
| Bugs that will persist | `KNOWN_ISSUES.md` (remove when fixed) |
| New unknowns | `OPEN_QUESTIONS.md` (remove when decided — move to Confirmed) |

## Rules

1. Prefer **editing** a bullet over adding a second copy.
2. If two files would repeat a list, keep the list in **one** file and link.
3. When a Proposed item is built, retag **Implemented** and delete speculative wording.
4. When the user overrides a decision, record the new decision and a one-line **why**; optionally note what was rejected.
5. Do not expand docs with implementation details that belong in code comments.
6. `PROJECT_CONTEXT.md` stays a **short index**. Details live under this folder.
7. `AGENTS.md` stays instruction-only; do not dump architecture there.

## Original Claude export

Path (not in repo): `~/Desktop/Flutter app ideas for career advancement - Claude.html`  
Chat: `https://claude.ai/chat/d5959e29-f796-4ea2-b436-8f2c65ab773e`

Re-read **only** if the user requests it or these docs contradict the user. If they paste missing turns (as with architecture/GoRouter), merge **Confirmed** facts into these files — do not store the transcript.

**2026-08-27:** User restored architecture chat (feature-first, `go`/`push`). Claude had recommended Riverpod; **user confirmed flutter_bloc** — keep Bloc.
