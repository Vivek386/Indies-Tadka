# Data model

**No field-level schema is confirmed.** No Freezed/Hive types in code yet.

**Confirmed patterns:** domain `entities` vs data `models` (e.g. `user_entity` / `user_model`); shared `pagination_model`; Hive for **offline recipe cache**; lineage as a **fork tree** (storage shape Open).

## Proposed entities (vocabulary only — not columns)

| Entity | Why |
| --- | --- |
| User | auth entity/model named in plan |
| Recipe | feed, create, fork |
| Recipe lineage / fork edges | `/recipe/:id/lineage`, `lineage_tree_widget` |
| HeritageRecipe | heritage + voice input |
| Region | Taste Map sheet |
| Group / Chat / CookOff | community module |
| FusionRecipe | AI Chef |
| Pagination | `shared/models/pagination_model.dart` |

## Local persistence

- **Hive:** Confirmed purpose = recipe cache. Onboarding flag vs Hive vs SharedPreferences still **Open**.
- **flutter_secure_storage:** Confirmed for secrets; token shape **Open**.

## Identifiers

- Recipe and chat IDs appear as path params `:id` (string). **Open:** UUID vs int vs slug.
