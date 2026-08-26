# Integrations

None are configured (no API keys, Firebase options, or Cloudinary cloud name in repo).

| Integration | Evidence | Status |
| --- | --- | --- |
| FastAPI | Chat + Dio checklist | Confirmed intent |
| Dio / PrettyDioLogger | pubspec | Declared |
| Cloudinary | `cloudinary_flutter` | Declared |
| Firebase Core + FCM | pubspec comment “Realtime chat” | Declared; **Open** whether chat is Firebase or FastAPI |
| flutter_map | Taste Map | Declared; **Open** tile provider (OSM vs other) |
| image_picker / video_player | Media | Declared |
| Hive | Offline recipe cache | Confirmed intent; not wired |
| flutter_secure_storage | Secrets | Confirmed intent; not wired |
| flutter_bloc | App state | Confirmed; `ThemeCubit` implemented |
| Freezed / dartz | Models / Either | Confirmed intent |
| connectivity_plus | Offline awareness | Declared |

**Assumed:** image upload may go client → Cloudinary, metadata → FastAPI. **Not decided.**
