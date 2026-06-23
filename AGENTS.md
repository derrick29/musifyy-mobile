# AGENTS.md

## Commands

```bash
flutter pub get                          # Install dependencies
dart run build_runner build              # Regen freezed/json_serializable/Drift code after model or schema changes
flutter analyze                          # Static analysis
flutter test                             # Run all tests
flutter test test/database_test.dart     # Run a single test file
flutter run                              # Dev run on connected device
flutter build apk --release              # Release APK
flutter build ios --no-codesign          # Release iOS (unsigned)
```

**Always run `dart run build_runner build` after editing models (`lib/data/models/models.dart`) or the Drift database schema (`lib/data/local_db/app_database.dart`).** The `.g.dart` and `.freezed.dart` files are generated and must be regenerated or the project won't compile.

## Architecture

- **State**: Riverpod (`flutter_riverpod`). Providers defined in `lib/app/providers.dart`.
- **Navigation**: `go_router` with `StatefulShellRoute.indexedStack` for bottom tabs (Create, Library, Lyrics, Settings). Router config in `lib/app/router/app_router.dart`.
- **Models**: `freezed` + `json_serializable` immutable models in `lib/data/models/models.dart`.
- **Database**: Drift/SQLite in `lib/data/local_db/app_database.dart`. 4 tables: `SongRecords`, `LyricsDraftRecords`, `PlaylistRecords`, `PlaylistSongRecords`. JSON columns (`tagsJson`, `tagExplanationsJson`, `tagRecommendationsJson`) store lists/maps as strings.
- **Audio storage**: Audio files are stored as files in app documents directory (managed by `FileStorageService`), never as SQLite BLOBs. Only file paths go in the database.
- **Feature structure**: Each feature under `lib/features/<name>/` has `application/` (controllers/providers) and `presentation/` (screens/widgets) subdirectories.
- **Services**: `LmStudioService` (OpenAI-compatible chat API), `ComfyUiService` (ComfyUI workflow API), `FileStorageService` (audio file I/O), `SettingsStore` (SharedPreferences).

## Testing

- All tests in `test/` directory. Uses `flutter_test` + `mocktail`.
- Drift tests use `AppDatabase.forTesting(NativeDatabase.memory())` for in-memory SQLite.
- Network-dependent tests use Dio's `httpClientAdapter` with a custom mock adapter to intercept HTTP calls.
- Widget tests (e.g. `navigation_menu_test.dart`) need `TestWidgetsFlutterBinding.ensureInitialized()` and use `pumpWidget` with a `ProviderScope`.
- Tests that read bundled assets (e.g. `bundled_workflow_test.dart`) also need `TestWidgetsFlutterBinding.ensureInitialized()` to access `rootBundle`.

## Key constraints

- **Lyrics generation and music rendering are single-flight**: only one LM Studio request or ComfyUI job runs at a time. The UI locks inputs during generation.
- **Audio player identity**: The player tracks the viewed song separately from the active audio session. Opening a Library card does not autoplay. Only pressing Play on a different preview switches the global player.
- **Audio is never a SQLite BLOB**: Save to Library copies audio into private managed storage; Export creates an independent user-owned copy.
- **External services required**: LM Studio (port 1234) and ComfyUI (port 8188) must be running on the same LAN. No IPs or secrets are baked into the app — users configure endpoints in Settings.
- **Bundled workflow**: `assets/workflows/ace_step_1_5_turbo.json` is loaded on first launch and auto-configured. Settings can import alternative API-format workflows.
- **`just_audio_background` must be initialized before `runApp`** (see `lib/main.dart`).
