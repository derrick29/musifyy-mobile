# Musifyy Solutions Document

## Solution Overview

Musifyy is a local-first Flutter client with four boundaries: presentation, application state, repositories, and infrastructure adapters. The database is the source of truth for saved work; API responses remain editable state until a successful audio file commit. LM Studio and ComfyUI are replaceable interfaces, which keeps every core flow testable without local models.

## Requirements Traceability

| Requirement | Solution Component | Notes |
| --- | --- | --- |
| FR-001–003 | GoRouter shell + Create controller | Retains composition state across tabs and routes. |
| FR-004–007 | LM Studio service, parser, song builder controller | Strict prompt plus layered recovery and targeted edit operations. |
| FR-008–010 | Workflow registry/injector, ComfyUI service, generation coordinator | Generic bindings avoid workflow-specific hardcoding. |
| FR-011 | App-scoped audio controller, Player, and export adapter | File-based playback plus distinct Save to Library and Export/Download actions. |
| FR-012–015, FR-021–022 | Drift DAOs, private managed file store, export adapter, Settings/Library | SQLite metadata, offline private audio, safe cleanup boundaries, and independent user-owned exports. |
| FR-016 | Stitch-derived theme extensions and reusable UI kit | Extends six owned Stitch screens to all requested states. |
| FR-017–018 | Endpoint policy, platform network config, sanitized logger | LAN usability with explicit privacy tradeoffs. |
| FR-019–020 | Fakes, in-memory DB, widget/golden/integration tests, platform projects | Deterministic validation plus physical-device release checks. |

## Technical Architecture

```mermaid
flowchart TD
  User["Creator"] --> UI["Flutter presentation"]
  UI --> State["Riverpod controllers"]
  State --> SongRepo["Song and draft repositories"]
  State --> GenRepo["Generation repositories"]
  SongRepo --> Drift["Drift / SQLite"]
  SongRepo --> Files["Private managed audio files"]
  SongRepo --> Export["Platform export / document destination"]
  GenRepo --> LM["LM Studio adapter"]
  GenRepo --> Comfy["ComfyUI adapter"]
  LM --> LMServer["Gemma server"]
  Comfy --> ComfyServer["Ace-Step workflow server"]
  State --> Player["just_audio controller"]
  Player --> Files
  State --> Voice["Speech and recording plugins"]
```

## Data Flow Diagram

```mermaid
flowchart LR
  Idea["Typed or spoken idea"] --> Request["Validated generation request"]
  Request --> LM["LM Studio"]
  LM --> Parse["Recover and validate JSON"]
  Parse --> Review["Editable Song Builder"]
  Review --> Inject["Inject workflow bindings"]
  Inject --> Queue["ComfyUI queue and poll"]
  Queue --> Temp["Atomic temporary download"]
  Temp --> Commit["Commit audio + Drift row"]
  Commit --> Player["Player and offline Library"]
  Commit --> Export["Optional user-owned audio + lyrics copy"]
```

## Sequence Diagram

```mermaid
sequenceDiagram
  actor User
  participant App as Musifyy
  participant LM as LM Studio
  participant C as ComfyUI
  participant FS as File Store
  participant DB as Drift

  User->>App: Enter or speak idea
  App->>LM: Generate structured song JSON
  LM-->>App: Chat completion
  App->>App: Recover, validate, show editor
  User->>App: Edit and generate music
  App->>C: POST /prompt with injected workflow
  C-->>App: prompt_id
  loop Until complete or deadline
    App->>C: GET /history/{prompt_id}
    C-->>App: queued, running, output, or error
  end
  App->>C: GET /view audio
  C-->>FS: Stream to .part file
  App->>FS: Validate and atomically rename
  App->>DB: Insert song in transaction
  App-->>User: Open ready track in Player
```

## Key Workflows

### Create and Review

1. Controller validates a non-empty prompt and combines the optional title, duration, and one comma-separated Tags field. Tags are trimmed, empty entries are discarded, and order is preserved for pasted AI recommendations.
   Vocal style is excluded from defaults and dedicated inputs: an empty value is omitted from guidance, while natural-language vocal instructions in the idea remain authoritative.
2. LM Studio receives the unified tags as the only user-entered style guidance, preserves those values, and requests unrestricted tag combinations with one-sentence explanations; parser normalization deduplicates but never truncates tags.
3. Parser recovers the narrowest plausible object, validates required values/ranges, merges custom tags, and supplies safe fallbacks when fewer than three recommendations are returned.
4. Song Builder holds a fully editable working copy, displays tag explanations, and exposes one Tags field with no Genre or Mood inputs. Targeted improve actions send the current text and update only intended fields.
5. A global LM single-flight gate disables Create/Song Builder/Lyrics Studio inputs for the active request while primary navigation stays usable.

### Generate More Tags

1. The user taps **Generate 10 more tags** in Song Builder.
2. The app sends the current song context, editable tags, and previous recommendation context to LM Studio, explicitly requesting 10 separate tag-combination recommendations.
3. The parser trims and deduplicates tags inside each recommendation, requires exactly 10 recommendation objects, and requires each object to include at least two tags plus a brief sound description.
4. The app appends all 10 new copyable recommendation bundles while leaving the editable Tags field and all other song fields unchanged.
5. Repeated requests repeat the same flow, so recommendation bundles accumulate as individually copyable combinations.

### Render and Save

1. Validate active workflow and every binding before showing rendering state.
2. Deep-copy the graph, inject title/lyrics/tag/prompt/duration values, and queue it.
   - Bundled graph mapping: `94.lyrics`, `94.tags`, `94.duration`, `98.seconds`, `104.filename_prefix`, output `104`.
3. Store `prompt_id` in coordinator state; poll with cancellation and deadline.
4. Select configured audio output, download atomically, then save one idempotent DB record.
5. On failure, retain the review model and any server prompt ID. Delete only incomplete `.part` files.
6. The app-level coordinator rejects a second render, survives route changes, and drives a persistent status pill. The independent audio player can play Library tracks during rendering.

### Library and Playback

1. Drift query composes search, genre, mood, language, favorite, and ordering filters.
2. Selecting a song opens by stable ID and loads its local file into the single player.
3. Favorite changes update Drift reactively. Delete confirms, stops playback if needed, removes the row transactionally, and then removes its managed private file with orphan cleanup fallback.
4. Save to Library owns one private audio file and its Drift metadata. Export/Download copies that file—and optionally a UTF-8 lyrics `.txt` sidecar—to a platform-selected destination without replacing the managed path.
5. External exports are user-owned and are never included in Clear History or library deletion cleanup.
6. Opening a song creates a non-playing preview. If it matches the active audio identity, controls attach to the existing position; otherwise the current track continues until the user presses Play to switch.
7. Drift schema v4 stores playlists and ordered playlist-song membership with foreign-key cascades; audio remains owned by the song record and is never duplicated per playlist.
8. The app-scoped player loads an ordered `AudioSource` queue from visible Library results or a playlist. Media item metadata supports background controls, while a persisted Autoplay preference decides whether index transitions continue or pause.
9. The selected file is published with `MediaItem` metadata to the platform media session, allowing playback and controls to continue through app backgrounding and device lock.
10. Import Audio first offers **Files** and, on iOS, **Music Library**. Files opens the native document picker with supported audio extensions; Music Library opens the media picker for non-DRM tracks. Both derive an editable title from the basename, validate the selection, copy it atomically into UUID-scoped private storage, then insert an imported-source song row with blank lyrics and generation metadata. Cancelling or failing removes partial files and creates no row.
11. Rename updates only the library title and media metadata; it does not rename or duplicate the managed audio. Imported tracks use the same favorites, playlist, queue, export, and safe-delete paths as generated tracks.

### Voice Prompt

1. Explain microphone/speech use before the OS prompt.
2. Start recognition/recording only after permission and service availability checks.
3. Stream partial recognized text into a clearly provisional prompt; commit final text when complete.
4. Restore the audio session for music and remove temporary recording according to the approved retention rule.

## Stitch Visual Translation

- Source project: `projects/14350678852243970651`.
- Reference screens: Create Music `70d097e...`, AI Song Builder `e32eedd...`, Generating Music `782c3ac...`, Music Player `a255cce...`, Music Library `edf9b23...`, Settings `58be56e...`.
- Deep dark base with Electric Purple `#9d00ff`, Neon Cyan `#00eefc`, and Magenta `#c400a2`; use gradients for primary AI actions.
- Hanken Grotesk headlines, Inter body, Geist metadata; 20px mobile margins, 16px stack gap, 32px sections.
- 16px controls, 24–32px major cards, pill chips/navigation, smoked-glass surfaces, restrained rim light and active-state glow.
- Flutter blur is reserved for a few bounded layers to avoid GPU overdraw; opaque tonal fallbacks preserve readability and performance.

## Edge Cases

- Empty/whitespace prompt, speech service absent, denied/permanently denied microphone permission.
- LM endpoint includes either base URL or full chat path; model unavailable; response content is object/list/string/fenced/prose/truncated/refusal.
- App backgrounds or loses Wi-Fi during generation; ComfyUI completes after client timeout; prompt disappears from history.
- Workflow node/input missing, JSON too large/invalid, output node emits images or multiple audio files, unsafe server filename.
- Audio download is zero bytes, interrupted, unsupported, or deleted outside the app.
- Export is cancelled, destination access is revoked, a same-name file exists, free space is insufficient, or audio succeeds while the optional lyrics sidecar fails.
- Duplicate completion events, repeated retry taps, DB write succeeds but cleanup fails, low disk space.
- Large lyrics, many tags, long translated strings, 200% text scale, reduced motion, narrow device, landscape keyboard.
- Tag-only response contains fewer than 10 unique values, repeats current/previous tags, returns more than 10 values, or returns an otherwise valid full-song response with an invalid tag subset.
- Clear cache while audio is playing; delete current song; regenerated song shares a title but must not share a path; external exports must remain untouched.

## Observability and Validation

- Correlation IDs connect local generation steps to LM requests and Comfy prompt IDs.
- Debug logging records durations, status classes, retries, and state transitions with sensitive-content redaction.
- User-visible diagnostics include endpoint category, last successful check, render elapsed time, and recovery action.
- Automated tests assert state transitions and cleanup invariants; live validation uses physical devices and user-configured servers.

## Rollout Plan

1. Foundation and Stitch-faithful static UI.
2. Settings, endpoint validation, and LM Studio lyrics flow.
3. Drift persistence, drafts, and offline library.
4. Foreground player and native sharing.
5. Workflow binding/import, ComfyUI rendering, atomic save, and generation state machine.
6. Voice input, platform permissions/network hardening, accessibility, and integration tests.
7. Physical-device LAN validation, Android release APK, and iOS personal-signing handoff.

The live-AI milestone is gated on a known-good Ace-Step workflow. All earlier layers remain testable with fixtures and fakes.
