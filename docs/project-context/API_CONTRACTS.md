# API contracts

**Confirmed:** FastAPI via Dio. Planned files: `core/network/dio_client.dart`, `api_interceptor.dart`, `network_info.dart`, `core/constants/api_endpoints.dart`. Interceptor intended for **token refresh** (token format still Open).

**Not confirmed:** base URL, auth header, versioning, REST vs OpenAPI file, any endpoint path or payload.

## Do not invent

Until the user (or a real OpenAPI spec) defines them, agents must **not** treat the following as contracts:

- `POST /auth/login`, JWT shape, refresh
- Recipe CRUD paths
- Multipart upload vs Cloudinary direct upload
- AI Chef generate endpoint
- WebSocket vs Firebase for chat

## Planned client pieces

| Item | Status |
| --- | --- |
| Dio + PrettyDioLogger | Declared in pubspec |
| `dio_client.dart` | Missing (chat checklist) |
| `dartz` Either for errors | Declared |
| Connectivity gating | Package declared only |

## When an API is added

Document here: method, path, auth, request/response fields, error codes. Keep this file as the contract source of truth; do not scatter endpoint lists in other docs.
