# Musifyy Tasks

## Milestone 1: Foundation and Visual System

- [ ] TASK-001: Create the Flutter application for iOS and Android with linting, environment defines, package setup, and generated-code workflow.
  - Acceptance: `flutter analyze` and the starter test pass on both platform projects.
  - Depends on: None
- [ ] TASK-002: Implement app bootstrap, Riverpod dependency graph, typed router, nested bottom-navigation shell, route errors, and lifecycle handling.
  - Acceptance: Every named screen deep-links and back navigation preserves tab state.
  - Depends on: TASK-001
- [ ] TASK-003: Translate the Stitch design system into Flutter tokens, typography, ThemeExtensions, reusable glass surfaces, chips, buttons, inputs, waveform, empty/error/loading panels, and responsive scaffolds.
  - Acceptance: Golden/widget checks cover key components at iPhone SE and 390px reference widths, dark default, text scale 200%, and reduced motion.
  - Depends on: TASK-001
- [ ] TASK-004: Build responsive static states for all seven requested screens from Stitch references.
  - Acceptance: Each screen renders usable loading, empty, content, and error variants without overflow.
  - Depends on: TASK-002, TASK-003

## Milestone 2: Settings and Networking

- [ ] TASK-005: Implement immutable models, enums, JSON converters, typed failures, sanitized logger, endpoint validator, Dio factories, cancellation, retry/backoff, and test clocks.
  - Acceptance: Model round-trips and network policy tests pass; non-idempotent requests are not blindly retried.
  - Depends on: TASK-001
- [ ] TASK-006: Implement settings persistence, forms, validation, clear actions, defaults, and platform local-network guidance.
  - Acceptance: Settings survive restart and invalid URLs cannot be saved as active endpoints.
  - Depends on: TASK-003, TASK-005
- [ ] TASK-007: Implement LM Studio service and repository with structured prompting, connection test, JSON recovery, response validation, timeout/cancel/retry, and fake service tests.
  - Acceptance: Fixtures for clean JSON, fenced JSON, prose-wrapped JSON, truncated JSON, refusal, timeout, 4xx, and 5xx behave predictably.
  - Depends on: TASK-005, TASK-006

## Milestone 3: Lyrics Creation

- [ ] TASK-008: Implement Create state/controller for prompt, genre, mood, draft preservation, validation, and lyrics generation.
  - Acceptance: A successful fake LM response navigates to populated Song Builder; retry retains the prompt.
  - Depends on: TASK-004, TASK-007
- [ ] TASK-009: Implement Song Builder editing plus regenerate/improve lyrics and improve tags operations.
  - Acceptance: Only the intended fields change for targeted improvements, undoable user text is not lost, and duration validates.
  - Depends on: TASK-008
- [ ] TASK-010: Implement Lyrics Studio with tone selection, local drafts, generation/improvement/tagging, and handoff to Song Builder.
  - Acceptance: A saved draft survives restart and promotes to a valid renderable request.
  - Depends on: TASK-007, TASK-012

## Milestone 4: Persistence and Library

- [ ] TASK-011: Define Drift database, songs/drafts/settings-support tables, indexes, DAOs, migration strategy, and in-memory database tests.
  - Acceptance: CRUD, search, combined filters, favorite, sort, draft, and migration tests pass.
  - Depends on: TASK-005
- [ ] TASK-012: Implement managed private file storage with sanitized names, UUID directories, `.part` atomic downloads, collision handling, orphan cleanup, storage reporting, and strict separation from user exports.
  - Acceptance: Interrupted writes do not appear as playable songs; deleting one song cannot remove another file; audio bytes are never stored as SQLite BLOBs.
  - Depends on: TASK-005
- [ ] TASK-013: Implement library repository/controllers and full Library UI.
  - Acceptance: Search is debounced, filters compose, empty/error states are distinct, and confirmed deletion updates DB and filesystem.
  - Depends on: TASK-004, TASK-011, TASK-012

## Milestone 5: Audio and ComfyUI

- [ ] TASK-014: Implement a lifecycle-safe `just_audio` controller and Player UI with load/play/pause/seek/volume/replay/error/favorite/share/regenerate, Save to Library, and Export/Download actions.
  - Acceptance: Local fixture audio plays and state streams drive controls without leaks or duplicate players; export creates a separate audio copy and optional lyrics `.txt` sidecar through the platform destination UI without changing the managed library path.
  - Depends on: TASK-004, TASK-013
- [ ] TASK-015: Define workflow schema, bundled example, import/validation UI, field bindings, and typed workflow injector.
  - Acceptance: Injection modifies a deep copy, validates node/input/output bindings, and never mutates the stored template.
  - Depends on: TASK-006
- [ ] TASK-016: Implement ComfyUI service/repository for connection test, queue, bounded polling, cancellation, history parsing, output selection, retrieval, and fake-server tests.
  - Acceptance: queued/running/success/error/missing-output/timeout/cancel fixtures map to typed outcomes.
  - Depends on: TASK-005, TASK-012, TASK-015
- [ ] TASK-017: Implement generation orchestration and progress UI with resumable in-app state, step errors, retry, cancel, autosave, and track handoff.
  - Acceptance: A complete fake run advances every step, saves exactly one song/audio file, and opens Player; retry does not duplicate records.
  - Depends on: TASK-009, TASK-013, TASK-016

## Milestone 6: Voice, Platform Hardening, and Release

- [ ] TASK-018: Implement microphone permission rationale, recording, speech recognition, waveform feedback, cancellation, unavailable/denied states, and temporary-file cleanup.
  - Acceptance: Prompt text receives recognized speech; denied and permanently denied permissions have useful recovery UI.
  - Depends on: TASK-008, TASK-012
- [ ] TASK-019: Configure Android manifest/network security/file sharing and iOS Info.plist/ATS/local-network/microphone/speech/share requirements with least-broad development allowances.
  - Acceptance: Physical-device smoke tests can reach configured LAN HTTP endpoints and share local audio.
  - Depends on: TASK-014, TASK-016, TASK-018
- [ ] TASK-020: Add accessibility semantics, focus behavior, keyboard handling, localization-ready strings, smooth/reduced animations, performance profiling, and privacy/help copy.
  - Acceptance: No critical accessibility findings; primary flows work with screen reader labels and large text.
  - Depends on: TASK-017, TASK-018
- [ ] TASK-021: Add integration tests for create-to-review, generation-to-player, library CRUD, settings persistence, and failure recovery using fakes.
  - Acceptance: Test suite is deterministic and does not require live LM Studio or ComfyUI.
  - Depends on: TASK-017, TASK-020
- [ ] TASK-022: Validate a live configurable LM Studio instance and the supplied production Ace-Step workflow on physical iOS and Android devices.
  - Acceptance: Both platforms complete the ten stated build goals over LAN, including retrieved audio playback.
  - Depends on: TASK-019, production workflow JSON
- [ ] TASK-023: Produce Android release APK and document Xcode personal-signing build steps, environment configuration, LAN troubleshooting, workflow binding, and data deletion.
  - Acceptance: `flutter build apk --release` succeeds and the iOS Runner archives/builds with a selected personal team.
  - Depends on: TASK-021, TASK-022

## Validation

- [ ] Run `dart format --output=none --set-exit-if-changed .`.
- [ ] Run generated-code verification and ensure no diff after `build_runner`.
- [ ] Run `flutter analyze` with zero warnings.
- [ ] Run `flutter test` including database, service, state, widget, and golden suites.
- [ ] Run Android debug/release builds and iOS no-codesign build.
- [ ] Verify microphone and speech flows on physical iOS and Android devices.
- [ ] Verify LAN HTTP connection guidance, timeout, retry, cancellation, and offline library behavior.
- [ ] Verify Stitch visual fidelity at 390px width and responsive behavior on small and large devices.
- [ ] Verify no endpoints, prompts, lyrics, workflow payloads, or secrets leak into production logs.
- [ ] Verify private saved tracks remain playable offline, exported copies remain after library deletion, and clearing history never deletes external user-owned exports.

## Implemented Workflow Adaptation

- [x] TASK-024: Bundle and auto-detect the supplied Ace-Step 1.5 Turbo workflow, including title, lyrics, music tags/caption, dual duration, and MP3 output bindings.
  - Acceptance: Workflow injection tests verify title sanitization, detailed tags, and identical values in `94.duration` and `98.seconds`.
  - Depends on: TASK-015
- [x] TASK-025: Add user title, duration, and custom-tag inputs plus explained AI tag recommendations with unrestricted tag counts.
  - Acceptance: User values are preserved and recommendation metadata is persisted locally.
  - Depends on: TASK-007, TASK-009, TASK-011
- [x] TASK-026: Serialize lyrics generation globally and disable editable lyrics/tag controls during the active request.
  - Acceptance: Create and Lyrics Studio cannot start overlapping LM requests, while navigation remains available.
  - Depends on: TASK-008, TASK-010
- [x] TASK-027: Replace per-tag explanations with copyable tag-combination recommendations containing any number of relevant tags.
  - Acceptance: Parser normalization preserves every unique model/custom tag without padding or truncation, Song Builder copies a complete combination, and SQLite schema v3 persists bundles.
  - Depends on: TASK-025
- [x] TASK-028: Keep one ComfyUI render alive across navigation and expose global status without blocking playback.
  - Acceptance: A second render is rejected, the status pill returns to Generation Progress, and saved tracks remain playable during polling.
  - Depends on: TASK-017
- [x] TASK-029: Separate track preview navigation from the active audio session.
  - Acceptance: Opening any song never autoplays or interrupts audio, reopening the active song preserves position, and Play explicitly switches tracks.
  - Depends on: TASK-014
- [x] TASK-030: Add background playback and platform media controls.
  - Acceptance: iOS no-sign release build succeeds with background-audio mode; Android declares a mediaPlayback foreground service; active tracks expose media metadata and survive app backgrounding.
  - Depends on: TASK-014, TASK-029
- [x] TASK-031: Add local playlist management using Drift schema v4.
  - Acceptance: Users can create, rename, and delete playlists; add/remove songs from multiple playlists; membership order persists without copying audio; database tests pass.
  - Depends on: TASK-011, TASK-013
- [x] TASK-032: Add Library/playlist playback queues and persisted Autoplay.
  - Acceptance: Play All and playlist playback advance in order, previous/next controls update the active track, autoplay can be changed in Settings or Player, and background media metadata follows the queue.
  - Depends on: TASK-030, TASK-031
- [x] TASK-033: Add atomic device-audio import and editable imported-track titles.
  - Acceptance: The native picker accepts supported audio without a privacy-key crash, the user can edit the derived title before import and rename it later, Drift schema v5 records the imported source, lyrics remain blank with a friendly player state, the private copied file works offline in playback/playlists/autoplay, and cancellation/failure leaves no row or partial file.
  - Depends on: TASK-012, TASK-013, TASK-014, TASK-032
- [x] TASK-034: Remove the default vocal type, visible Vocal Style input, and hidden vocal-style injection.
  - Acceptance: Settings and Song Builder have no vocal field; new and regenerate requests use an empty vocal style; LM prompts omit the vocal line when blank; existing stored settings with the retired key load safely.
  - Depends on: TASK-006, TASK-007, TASK-008, TASK-010
- [x] TASK-035: Add a Files/document-provider source to audio import.
  - Acceptance: Import Audio offers Files on both platforms and Music Library on iOS; Files accepts supported extensions from local/iCloud/provider locations; both routes preserve title editing and atomic managed copying; cancelling either picker leaves the app and library unchanged.
  - Depends on: TASK-033

## Unified Tags Input

- [x] TASK-036: Replace Create's custom-tags field plus genre/mood chips with one Tags text field.
  - Acceptance: The field accepts pasted comma-separated AI tags, retains its value in controller state, and Create renders no separate genre or mood controls.
  - Depends on: TASK-025
- [x] TASK-037: Remove Song Builder's Genre and Mood inputs while keeping its existing editable Tags field and recommendation-copy flow.
  - Acceptance: Song Builder has one user-editable style input labeled Tags; copied recommendations can be pasted directly into it; generation and rendering still succeed.
  - Depends on: TASK-036
- [x] TASK-038: Normalize the unified Tags field into the LM request and add regression tests.
  - Acceptance: Empty entries and surrounding whitespace are removed, all unique tags are preserved, no separate user-selected genre/mood values are injected, and Flutter analysis/tests pass.
  - Depends on: TASK-036, TASK-037

## Generate More Tag Recommendations

- [x] TASK-039: Replace the Song Builder “Improve tags” action with “Generate 10 more tags” and give it a recommendation-only loading path.
  - Acceptance: The button clearly communicates the count, is disabled during the request, and does not overwrite title, lyrics, music prompt, metadata, or the editable Tags text.
  - Depends on: TASK-038
- [x] TASK-040: Update the LM prompt/parser contract to request exactly 10 separate tag-combination recommendations using the current song, current tags, and previous recommendations as context.
  - Acceptance: A successful response yields exactly 10 recommendation objects; each object has a brief sound description and a copyable list of at least two normalized tags.
  - Depends on: TASK-039
- [x] TASK-041: Append each successful 10-recommendation batch to the current recommendation list and add regression tests.
  - Acceptance: Repeated requests accumulate 10 new bundles per request, prior bundles remain copyable, the Tags field remains unchanged, and Flutter analysis/tests pass.
  - Depends on: TASK-040
