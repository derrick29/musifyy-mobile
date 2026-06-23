# Musifyy Technical Design Specification

## Recommended Tech Stack

Versions below are current stable references verified 2026-06-20; implementation will use compatible constraints resolved by `flutter pub get`, not a mixture that violates the installed Dart SDK.

| Layer | Recommendation | Version / Stability | Rationale | Editable Notes |
| --- | --- | --- | --- | --- |
| Framework | Flutter / Dart | Flutter docs baseline 3.44.0 | One native-quality codebase for iOS and Android. | Pin Flutter in CI/FVM after checking the installed SDK. |
| State/DI | `flutter_riverpod` + generator | 3.3.1 stable | Testable async state, scoped dependencies, disposal. | Generator can be omitted if build time becomes painful. |
| HTTP | `dio` | 5.9.2 stable | Timeouts, cancellation, downloads, interceptors, adapters. | Retry policy remains app-owned and explicit. |
| Database | `drift` + SQLite | 2.34.0 stable | Typed queries, reactive library streams, migrations, in-memory tests. | Preferred over untyped direct SQLite. |
| Navigation | `go_router` | 17.3.0 stable | Shell routes, deep links, redirect/error support. | Use typed route wrappers where practical. |
| Models | `freezed_annotation` / `freezed` / `json_serializable` | 3.1.0 / 3.2.5 / compatible stable | Immutable value types and predictable JSON. | Keep API DTOs separate from DB companions. |
| Audio | `just_audio`, `just_audio_background`, `audio_session` | 0.10.5 / 0.0.1-beta.17 / 0.2.3 | Local-file playback, app-external media controls, background service, and interruption policy. | One global player matches the background package's intended use case. |
| Voice | `record`, `speech_to_text`, `permission_handler` | Latest compatible stable at implementation | Recording, platform recognition, permission recovery. | Recognition availability is device/locale dependent. |
| Files/share/export | `path_provider`, `path`, `share_plus`, platform document destination API, `file_picker`, `uuid` | Latest compatible stable | Private managed storage, native sharing, workflow import, user-owned exports, and stable IDs. | Use the narrowest compatible Android/iOS destination API after plugin compatibility validation. |
| Logging | `logging` with sanitized adapter | Latest compatible stable | Structured severity without production data leakage. | Crash reporting is not enabled by default. |
| Testing | `flutter_test`, `mocktail`, Drift in-memory DB, fake Dio adapter | Latest compatible stable | Deterministic tests without live AI servers. | Live tests remain opt-in/manual. |

Release references: Flutter (https://docs.flutter.dev/release), Riverpod (https://pub.dev/packages/flutter_riverpod), Dio (https://pub.dev/packages/dio), Drift (https://pub.dev/packages/drift), go_router (https://pub.dev/packages/go_router), Freezed (https://pub.dev/packages/freezed), just_audio (https://pub.dev/packages/just_audio).

## Existing Project Context

- Workspace is empty as of 2026-06-20 and is not a Git repository.
- A Flutter SDK exists at `/Users/derrick/Documents/Flutter/flutter`, but sandboxed `flutter --version` attempted cache writes outside the workspace. SDK compatibility must be checked at implementation start.
- The owned Stitch project is available and includes six reference screens plus a design system. Lyrics Studio and expanded state variants must be derived consistently.

## Project Setup

- App/package name: `musifyy`; display name: `Musifyy`.
- Reverse-domain IDs should be supplied before release; provisional IDs may use `com.musifyy.app`.
- Environments use `--dart-define` only for safe defaults/feature flags. User endpoint values live in local preferences; no secret is embedded.
- Generated source is committed for reproducible builds and checked for staleness in validation.
- Live API tests are excluded from the default test suite.

## Proposed Folder Structure

```text
lib/
├── app/
│   ├── app.dart
│   ├── bootstrap.dart
│   ├── router/
│   ├── theme/
│   └── widgets/
├── core/
│   ├── constants/
│   ├── errors/
│   ├── logging/
│   ├── network/
│   ├── storage/
│   └── utils/
├── data/
│   ├── local_db/
│   │   ├── daos/
│   │   ├── tables/
│   │   └── app_database.dart
│   ├── models/
│   ├── repositories/
│   └── services/
├── features/
│   ├── create_music/
│   │   ├── application/
│   │   ├── domain/
│   │   └── presentation/
│   ├── lyrics_studio/
│   ├── music_generation/
│   ├── music_player/
│   ├── library/
│   └── settings/
└── main.dart
assets/
├── workflows/
├── fonts/
└── images/
test/
├── fixtures/
├── unit/
├── widget/
└── golden/
integration_test/
```

Each feature uses the layers it needs; no empty ceremonial files. Domain interfaces do not import Flutter, Dio, Drift, or platform plugins.

## Data Models

### `Song`

`id`, editable `title`, `lyrics`, immutable `tags`, `genre`, `mood`, `language`, `vocalStyle`, `originalPrompt`, `musicPrompt`, managed private `audioFilePath`, `sourceType` (`generated` or `imported`), optional `originalFileName`, `createdAt`, `updatedAt`, `isFavorite`, optional `durationSeconds`, `generationPromptId`, `workflowName`, and `schemaVersion`. External export paths are not authoritative library paths and are not required to be persisted. Imported songs initialize lyrics and generation-only metadata to empty values.

### `SongGenerationRequest`

Original prompt, normalized unified tags, language/duration defaults, blank optional vocal guidance, optional existing lyrics, and operation (`generate`, `regenerateLyrics`, `improveLyrics`, `improveTags`). Existing genre/mood fields may remain temporarily in serialized models for backward compatibility, but new UI input does not populate them.

### `SongGenerationResult` / `LyricsGenerationResult`

Validated structured LM output. `SongGenerationResult` contains every render field plus a tag-to-explanation map; `LyricsGenerationResult` permits lyrics-focused operations without inventing unrelated values. User-supplied title/tags are preserved and merged with unrestricted recommendations.

For the existing internal `improveTags` operation, the controller uses a recommendation-only merge: it preserves the active `SongGenerationResult`, validates exactly 10 response recommendation objects, and appends all 10 `TagRecommendation` bundles. Each bundle contains a brief sound description and a copyable tag combination of at least two tags. Keeping the internal enum avoids a generated-model migration; the visible action is renamed to “Generate 10 more tags.”

### `AppSettings`

LM endpoint/model, ComfyUI base URL/workflow ID, workflow bindings, theme mode, language/genre/duration defaults, voice enabled, autosave, and retry/polling preferences. There is deliberately no default vocal type or dedicated vocal-style input; model-returned vocal style may remain song metadata. Endpoint fields are URI strings with normalization helpers.

### `GenerationStep`

`id`, display label, status enum, optional message, optional progress, timestamps. Overall generation state also holds request ID, Comfy prompt ID, cancellation flag, and failure.

### `ComfyUIWorkflow`

`id`, `name`, raw JSON map, `bindings`, output selector, imported timestamp, and validation result. A binding contains `nodeId`, `inputKey`, and value transform (`string`, joined tags, seconds).

### `ApiConnectionStatus`

Sealed states: idle, testing, connected (latency/server detail), invalidConfiguration, unreachable, timedOut, incompatible, unauthorized, and serverError.

### Storage Tables

- `songs`: scalar song fields; tags stored in normalized `song_tags` for search/filter correctness.
- `song_tags`: song ID + tag with composite primary key and cascade delete.
- `lyrics_drafts`: prompt, tone, lyrics, tags JSON, timestamps.
- `workflows`: workflow JSON and bindings JSON; one active workflow ID in preferences.
- Database indexes: created time, favorite, genre, mood, language, normalized title; FTS may be added only after measuring LIKE search.

## Local Persistence and File Storage

- Drift-backed SQLite is the source of truth for structured local data: songs, complete lyrics, tags, prompts, genres, moods, languages, vocal styles, favorites, timestamps, drafts, workflow configuration, and the path to each managed audio file.
- Generated audio bytes are stored as files under Musifyy's application documents directory, organized by song UUID. SQLite stores only the managed path and file metadata; it never stores audio BLOBs.
- Device imports begin with a source chooser. **Files** uses a custom-extension document picker for MP3, WAV, M4A, AAC, FLAC, OGG, and Opus—including iCloud Drive and installed document providers. On iOS, **Music Library** uses the audio/media picker for locally available, non-DRM tracks. Both copy through a `.part` file into the same UUID-scoped managed storage, validate a non-empty platform-decodable audio file, and then commit the SQLite row. Picker paths are never retained as authoritative playback paths.
- **Save to Library** atomically moves a completed `.part` download into the private song directory and inserts or updates its Drift record in an idempotent transaction. The saved track is then available offline.
- **Export/Download** is a separate user action. It copies the managed audio file to a destination chosen through the Android/iOS platform UI and may also write a UTF-8 `.txt` sidecar containing title, lyrics, tags, and prompt metadata.
- Exported files are user-owned copies outside Musifyy's managed directory. Musifyy does not use them as playback sources, track their continued existence as authoritative state, or delete them when library/history data is cleared.
- App uninstall normally removes private SQLite data and managed audio. Copies exported to Files, Downloads, or another user-selected provider are outside that lifecycle and should survive subject to the destination provider's behavior.
- File names are sanitized display names plus a short stable identifier; all managed operations verify canonical path containment before reading, replacing, or deleting files.
- Drift schema v5 adds `source_type` and nullable `original_file_name` with backward-compatible defaults of `generated` and `null`.

## APIs and Integrations

### LM Studio

- Accept either a base `/v1` URL or a complete `/v1/chat/completions` URL and normalize once.
- `POST` an OpenAI-compatible chat completion with system instruction, user idea, selected context, low temperature, and JSON response instructions.
- Omit vocal-style guidance when the optional per-song value is blank. The model may choose a suitable vocal approach from the idea, but the app must not inject a hidden gender, voice, or performance default.
- Prefer `response_format` JSON schema when supported; on a 4xx capability error, retry once without it and rely on prompt + parser.
- Parser order: decoded response object → content string JSON → fenced block → first balanced JSON object → typed parse/validation failure.
- LM requests describe the unified user tags as the authoritative style guidance. Legacy genre/mood response fields can still be parsed and persisted so existing saved data remains compatible, but they are not presented as separate inputs.
- The tag-only request includes current tags plus all prior recommended tags as exclusions and instructs the model to return exactly 10 concise new tags. The parser trims and deduplicates in response order, rejects duplicates against exclusions, takes no more than 10, and fails validation when fewer than 10 remain.
- Retry only connect errors, 408, 429, and 5xx up to two retries with jittered exponential backoff. Do not retry validation/refusal/4xx configuration errors.
- Connection test is lightweight and cancellable; it reports latency and model mismatch clearly.

### ComfyUI

- Base URL only, normalized without trailing slash.
- `POST /prompt` with `{prompt: workflow, client_id}` and capture `prompt_id`.
- Poll `GET /history/{prompt_id}` with capped interval/backoff and overall render deadline; pause UI updates when the app is backgrounded without losing the prompt ID.
- Parse node `outputs` for `audio`, `files`, or configured selector; build `GET /view?filename=...&subfolder=...&type=...` safely.
- Download to `<song-dir>/<uuid>.<ext>.part`, validate non-empty bytes and media extension/content type, then atomically rename.
- Cancellation stops client polling and attempts queue interruption only if a supported, explicitly implemented ComfyUI endpoint is configured. It must not claim server-side cancellation otherwise.
- Workflow injection deep-copies JSON and validates every configured node/input before queueing.
- The bundled Ace-Step graph maps title to `104.filename_prefix`, lyrics to `94.lyrics`, the music caption plus all tags to `94.tags`, and duration to both `94.duration` and `98.seconds`; both duration values must remain identical.

### Voice and Audio

- `speech_to_text` converts speech to editable prompt text; `record` provides explicit recording UX/waveform and a fallback artifact where supported.
- Audio session configuration is reapplied when switching between recording/recognition and music playback to avoid plugin conflicts.
- Only one app-level `AudioPlayer` exists; it is disposed by the application provider at shutdown.
- `just_audio_background` publishes the active song as a `MediaItem`; iOS declares `UIBackgroundModes=audio`, while Android declares the media-playback foreground service, media-button receiver, wake lock, and API 34 media-playback permission.

## State Management

- Providers expose service interfaces and repositories; production and fake implementations are overrideable.
- Screen controllers are Riverpod Notifiers/AsyncNotifiers with immutable state.
- A shared lyrics-generation gate serializes LM operations across Create and Lyrics Studio. A non-auto-disposed application-level music coordinator owns the sole ComfyUI job and is watched above the router so route changes cannot dispose it.
- Create state exposes one raw tags string. At request time it is split on commas, trimmed, stripped of empty values, and deduplicated without reordering. Genre and mood are not separate interactive state.
- Song Builder handles tag-only requests separately from full-song synchronization: current controllers are snapshotted, only `tagRecommendations` and their explanation metadata are appended on success, and all editable fields remain byte-for-byte unchanged.
- Database streams drive Library/favorites. Derived filters are pure state and query parameters.
- Generation is a coordinator state machine; UI never calls Dio or Drift directly.
- A router-level generation status overlay reports rendering, ready, and error states on every screen and links back to the progress route; audio playback uses an independent app-scoped player.
- The player maintains an explicit active-song identity separately from the routed preview ID. Route entry performs metadata/file validation only; `setFilePath` is called solely when Play explicitly switches to a different song.
- Route extras are not the sole source of data. Stable IDs or retained providers support restoration and deep linking.

## Security and Privacy

- No API key is required by default. If custom headers are later supported, store secrets in platform secure storage and redact them from logs.
- Explain that plain HTTP exposes prompts/audio on the LAN. Production remote endpoints should use HTTPS.
- Android cleartext access should use a network security configuration appropriate to user-supplied LAN hosts; iOS ATS/local-network exceptions and descriptions must be explicit. Platform constraints mean arbitrary LAN HTTP may require a documented broader development allowance.
- Validate URI schemes (`http`/`https`), prevent file/unsupported URI use, and never interpolate URLs into shell commands.
- Treat imported workflow JSON, export names, destinations, and server filenames as untrusted. Enforce size limits, map shape checks, safe basename generation, destination API boundaries, and app-directory containment for managed files.
- Logs use request IDs and error categories, not prompt/lyrics/audio contents or full URLs with query strings.

## Error Handling

- Map plugin, Dio, parser, DB, filesystem, permission, and playback failures into sealed `AppFailure` categories with user-safe messages and retained diagnostic causes.
- UI offers retry only where meaningful, setup navigation for configuration errors, OS settings for permanently denied permissions, and cancel for long operations.
- Persist a song only after audio commit. With autosave, use one DB transaction keyed by generation ID to prevent duplicates.
- Polling has a visible elapsed time, last-known state, overall deadline, and manual “check again” after timeout.

## Testing Strategy

- Unit: JSON recovery, workflow injection, endpoint normalization, retries, error mapping, validators, state transitions, storage containment.
- Repository/DB: in-memory Drift CRUD, migrations, search/filter composition, cascades, idempotent saves.
- Service: fake HTTP adapter fixtures for LM Studio and ComfyUI; fake clock removes real polling delays.
- Widget: all screen states, form validation, large text, semantics, route transitions, controller overrides.
- Golden: key Stitch-comparable content states at 390px and small-device widths.
- Integration: full flows with fake services; separate manual LAN checklist against real servers and physical devices.

## Deployment and Operations

- Android: min SDK determined by plugin compatibility; INTERNET, microphone, scoped storage/share provider, user-selected document destination, and cleartext/LAN configuration; build release APK without broad legacy storage permission.
- iOS: deployment target determined by plugins; microphone, speech recognition, local network, ATS, native document/share destination, and required usage descriptions; Xcode personal team signing.
- No analytics or crash reporting in v1. A privacy-preserving opt-in provider can be added later.
- Document workstation binding (`0.0.0.0` where appropriate), firewall, same-Wi-Fi, IP changes, and connection test interpretation without hardcoding an address.

## AI Recommendations

- Recommended: require explicit workflow bindings instead of guessing Ace-Step node IDs.
- Recommended: preserve input/edit state on every recoverable error and add cancel tokens to all long requests.
- Recommended: bundle a non-secret demonstrative workflow only after validating it against the user's installed Ace-Step custom nodes.
- Recommended: use deterministic visual waveform bars unless real waveform extraction materially improves the player later.
- Recommended: keep Save to Library and Export/Download as visibly separate actions so users understand which copy Musifyy manages.

## Tradeoffs

- Drift adds code generation but makes local querying and migrations substantially safer.
- User-configurable HTTP LAN endpoints are practical but require broader platform network allowances than a fixed HTTPS host.
- Polling is broadly compatible with ComfyUI; WebSocket progress could be more granular but increases lifecycle complexity and is not necessary for completion detection.
- A generic workflow binding UI takes more work than fixed node IDs but prevents immediate breakage across Ace-Step workflow variants.
- Keeping audio as files rather than SQLite BLOBs introduces filesystem cleanup responsibilities, but materially improves playback, database size, migrations, and export behavior.

## Open Technical Questions

- Production bundle identifier and Android application ID.
- Exact production Ace-Step workflow JSON and its output structure.
- Whether the installed Flutter/Dart versions satisfy Riverpod 3 and the latest Drift toolchain; resolve before package pinning.
- Whether remote servers need bearer/custom-header authentication in v1.
