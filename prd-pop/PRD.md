# Musifyy Product Requirements Document

## Project Description

Musifyy is an offline-friendly Flutter mobile studio for turning a spoken or typed song idea into editable song metadata and original audio. It uses user-configured LM Studio and ComfyUI servers; no generative model runs on-device.

## Goals

- Ship one maintainable Flutter codebase for iOS and Android.
- Let a user create, review, render, save, download/export, play, search, favorite, share, regenerate, and delete AI songs.
- Keep API endpoints, model choice, and ComfyUI workflow user-configurable.
- Remain useful offline for saved songs, drafts, metadata, and audio playback.
- Match the owned Google Stitch project `Musifyy AI Music Studio` (`projects/14350678852243970651`).

## Non-Goals

- Running language or audio models on the phone.
- Hosting, authenticating, or remotely exposing LM Studio or ComfyUI.
- Cloud accounts, cloud sync, subscriptions, social feeds, or music distribution.
- Background generation after the OS terminates the app.
- Guaranteed compatibility with arbitrary ComfyUI graphs without field bindings.

## Target Users

- Songwriters and hobbyists exploring ideas quickly.
- Producers using a local workstation as an AI generation server.
- Multilingual creators, especially Tagalog-English writers.

## User Stories

| ID | User Story | Acceptance Criteria |
| --- | --- | --- |
| US-001 | As a creator, I want to type or speak a song idea so I can start naturally. | Given input is enabled, when text or recognized speech is entered, then the prompt is editable and can be submitted. |
| US-002 | As a creator, I want one tags input for all style guidance so I can paste AI recommendations without deciding whether each tag is a genre or mood. | Create and Song Builder each show one editable comma-separated Tags field and no separate genre or mood input. |
| US-003 | As a creator, I want structured lyrics and metadata from LM Studio so I can refine them. | A valid response populates title, lyrics, tags, prompt, genre, mood, language, vocal style, and duration; messy fenced JSON is recovered when possible. |
| US-003A | As a creator, I want to provide my own title, duration, and tags while still receiving AI guidance. | The exact non-empty title and custom tags are preserved, duration is explicit, and LM Studio recommends unrestricted tag combinations with brief explanations. |
| US-003B | As a creator, I want to request multiple tag-combination ideas without rewriting my current tags. | Each request adds 10 separate copyable tag-combination recommendations; every recommendation includes multiple tags and a brief description of how the music will sound. |
| US-004 | As a creator, I want to edit or improve the generated song before rendering. | Title, lyrics, tags, language, duration, and music prompt remain editable; validation prevents an invalid render request. |
| US-005 | As a creator, I want to render through my Ace-Step workflow so I receive original audio. | The app injects bound values, queues the workflow, polls history, retrieves audio, and records visible step state. |
| US-006 | As a listener, I want full playback controls so I can audition the track. | A local file supports load, play, pause, seek, volume, replay, and surfaced playback errors. |
| US-007 | As a creator, I want a local library so my tracks remain available offline. | Saved metadata and audio can be searched, filtered, sorted, favorited, opened, shared, and deleted without API access. |
| US-007A | As a creator, I want to download/export my work so I can keep it outside Musifyy. | Given a saved track, when the user chooses Export/Download, then the app writes an audio copy and, if selected, a lyrics `.txt` sidecar through the platform destination UI; exported files remain independent of Musifyy's managed library. |
| US-007B | As a listener, I want to import music already on my phone so I can play and organize it in Musifyy. | A platform audio picker imports a private managed copy with an editable title and blank lyrics; the track supports normal playback, favorites, playlists, queues, export, rename, and deletion. |
| US-008 | As a songwriter, I want a lyrics-only workspace so I can develop words before rendering. | Drafts can be generated, improved, tagged, saved, edited, and promoted to Song Builder. |
| US-009 | As a self-hosting user, I want connection settings and tests so setup problems are understandable. | URLs/model/workflow persist locally; connection tests distinguish invalid URL, timeout, unreachable host, and incompatible response. |
| US-010 | As a mobile user, I want safe failure and recovery so a transient server issue does not destroy work. | User input and completed output remain intact after errors; retry is explicit and idempotent where practical. |

## Functional Requirements

| ID | Requirement | Priority | Source |
| --- | --- | --- | --- |
| FR-001 | Provide Create, Song Builder, Generation Progress, Player, Library, Lyrics Studio, and Settings routes with persistent bottom navigation for primary destinations. | Must | User prompt |
| FR-002 | Accept multiline text, recorded audio, and on-device speech recognition with permission and availability states. | Must | User prompt |
| FR-003 | Persist the unified tags text, prompt text, and in-progress generated content across navigation. | Must | User request |
| FR-004 | Call an OpenAI-compatible LM Studio chat-completions endpoint with a strict JSON schema prompt and configurable model. | Must | User prompt |
| FR-005 | Apply connect/send/receive timeouts, cancellation, bounded exponential retry for transient failures, and typed errors. | Must | User prompt |
| FR-006 | Recover JSON from direct objects, JSON strings, Markdown fences, surrounding prose, and the first balanced object; reject incomplete required fields with a useful error. | Must | User prompt |
| FR-007 | Support regenerate lyrics, improve lyrics, improve tags, and full editable song review. | Must | User prompt |
| FR-008 | Load a bundled or imported ComfyUI workflow JSON and persist configurable bindings for lyrics, tags, prompt, duration, title, and output node. | Must | User prompt + AI recommendation |
| FR-009 | Submit to `/prompt`, poll `/history/{prompt_id}`, identify output audio, retrieve it through `/view`, and atomically save it to app storage. | Must | User prompt |
| FR-010 | Model Prompt captured, Lyrics generated, Tags generated, Music rendering, and Track ready independently as pending, processing, complete, or error. | Must | User prompt |
| FR-011 | Provide player controls, stylized waveform, Save to Library, Export/Download, platform share, favorite, and regenerate actions. | Must | User prompt |
| FR-012 | Persist song metadata, lyrics, tags, prompts, settings, drafts, favorites, timestamps, and managed audio paths in Drift/SQLite with migration support; audio bytes must remain as files rather than database BLOBs. | Must | User prompt + confirmed storage decision |
| FR-013 | Search title/lyrics/prompt/tags; filter genre/mood/language/favorites; sort newest-first; delete with confirmation and remove owned audio safely. | Must | User prompt |
| FR-014 | Persist settings for endpoints, model, workflow, theme, defaults, voice input, autosave, and output folder display. | Must | User prompt |
| FR-015 | Clear cache separately from generation history, with destructive confirmation and partial-file cleanup. | Must | User prompt |
| FR-016 | Use the Stitch dark design tokens, responsive safe-area layout, glass cards, gradient actions, accessible touch targets, loading/empty/error states, and reduced-motion-compatible animation. | Must | User prompt + Stitch reference |
| FR-017 | Enable local HTTP development access with explicit platform configuration and an in-app same-Wi-Fi explanation. | Must | User prompt |
| FR-018 | Log diagnostics without prompt, lyrics, endpoint credentials, or full workflow payloads in production. | Must | Production requirement |
| FR-019 | Include unit tests for parsers/services/repositories/state and widget tests for critical states and flows. | Must | Production requirement |
| FR-020 | Produce a release-capable Android project and iOS project compatible with Xcode personal signing. | Must | User prompt |
| FR-021 | Store generated audio in Musifyy's private application documents storage for offline playback and provide a user-initiated export/download flow to a platform-selected external destination. | Must | Confirmed storage decision |
| FR-022 | Keep exported files independent from Musifyy's managed library: deleting history or uninstalling the app must not intentionally delete external exports, while deleting a library item must remove its managed private audio file. | Must | Confirmed storage decision |
| FR-023 | Bundle the supplied Ace-Step 1.5 Turbo graph and bind `94.lyrics`, `94.tags`, `94.duration`, `98.seconds`, and `104.filename_prefix`/output by default, while retaining editable workflow import and bindings. | Must | User-supplied workflow |
| FR-024 | Accept an optional user title, explicit duration, and one comma-separated Tags field before lyrics generation; preserve it and add explained AI tag recommendations without imposing a tag-count limit. | Must | User request |
| FR-025 | Permit only one LM lyrics/tags operation at a time across Create and Lyrics Studio, disabling their editable controls until it completes while leaving navigation available. | Must | User request |
| FR-026 | Return tag recommendation bundles containing a combined-sound description and every relevant tag, with no minimum or maximum tag count and one-tap copy for each complete tag list. | Must | User request |
| FR-027 | Permit only one ComfyUI music render at a time while allowing navigation and playback of saved tracks; expose persistent queued/rendering/ready/error status that reopens Generation Progress. | Must | User request |
| FR-028 | Separate viewed-song state from the active audio session: opening a song must not autoplay or interrupt audio, reopening the active song must preserve position, and pressing Play on another song must explicitly switch tracks. | Must | User request |
| FR-029 | Let users create, rename, and delete local playlists and add or remove a saved song from multiple playlists without duplicating audio. | Must | User request |
| FR-030 | Build ordered Library/playlist playback queues with previous/next controls and a persisted Autoplay preference that advances tracks during foreground or background playback. | Must | User request |
| FR-031 | Continue active playback while Musifyy is backgrounded or the device is locked, with iOS Control Center/lock-screen and Android media-notification controls plus platform interruption handling. | Must | User request |
| FR-032 | Import platform-selected audio into Musifyy's private managed library, preserve the original extension, initialize lyrics and generated metadata as blank, identify it as imported, and allow its title to be edited during import and later from the Library. | Must | User request |
| FR-033 | Remove the default vocal type preference, visible Vocal Style input, and all automatic vocal-style injection from new and regenerate flows. Users may still describe vocals naturally in the song idea. | Must | User request |
| FR-034 | Offer separate import sources for Files/document providers and, on iOS, the non-DRM Apple Music library; both sources must feed the same title-editing, atomic-copy, validation, and persistence flow. | Must | User request |
| FR-035 | Remove separate genre and mood controls from Create and Song Builder. Use the unified Tags field as the only user-editable music-style input and pass its normalized values to LM Studio for generation and improvement. | Must | User request |
| FR-036 | Replace the Song Builder “Improve tags” action with “Generate 10 more tags.” Each successful request must preserve the current song fields and editable Tags value, add exactly 10 separate tag-combination recommendations, and retain earlier recommendation bundles. | Must | User request |
| FR-037 | Each generated tag recommendation must contain a copyable comma-separated tag combination of two or more concise tags plus a brief description explaining the intended sound or style direction. | Must | User clarification |

## References

- Local implementation reviewed: `lib/features/create_music/presentation/create_music_screen.dart`, `lib/features/create_music/presentation/song_builder_screen.dart`, `lib/features/create_music/application/create_music_controller.dart`, and `lib/data/services/lm_studio_service.dart`.

- User build brief in this thread.
- Google Stitch project `projects/14350678852243970651`, including Create Music, AI Song Builder, Generating Music, Music Player, Music Library, and Settings screens.
- Stitch design system asset `assets/e0de25b7e08541c78a07cbfc425217df`.
- Flutter 3.44 documentation baseline, verified 2026-06-20: https://docs.flutter.dev/release
- Package releases are recorded in `TDS.md` and will be resolved together before implementation.

## Assumptions

- Genre and mood remain readable as legacy/generated metadata for existing songs, but users no longer enter or edit them separately because the unified Tags field is the authoritative style input.
- “10 AI tag recommendations” means 10 separately described recommendation bundles per request. Each bundle contains a short tag combination, such as `tag1, tag2, tag3`, plus a brief sound description.
- Generated recommendations remain suggestions and are not inserted into the editable Tags field automatically, avoiding unexpected changes to the user's render input.
- The first release is single-user and stores all content only on-device because no account or backend is requested.
- Speech recognition uses the platform speech service and may require network access depending on the OS because fully offline recognition is not guaranteed.
- Voice recording is retained as prompt input evidence but is not uploaded unless a future transcription API is added; recognized text is what LM Studio receives.
- ComfyUI workflows vary, so node/input bindings are configuration rather than hardcoded node IDs.
- Generated audio ownership and model licensing are the operator's responsibility because Musifyy only orchestrates self-hosted services.
- Light theme is supported as a preference, while dark is the authored and default visual experience.
- “Save to Library” commits metadata to Drift/SQLite and audio to Musifyy's private application storage; “Export/Download” creates a separate user-owned audio copy and optional lyrics `.txt` file through the platform destination UI.
- SQLite stores metadata and managed file paths, not audio BLOBs, to keep queries, migrations, backups, and playback efficient.
- Imported audio is copied into Musifyy's private storage rather than played from a temporary picker path, ensuring continued offline access while keeping deletion ownership explicit.
- Private library data is normally removed when the app is uninstalled; user-exported copies are outside Musifyy's lifecycle and are not intentionally deleted by the app.

## Open Questions

- Which exact Ace-Step 1.5 Turbo workflow JSON should be the production default? Impact: determines default node IDs, input names, output node, and whether a bundled sample can generate without setup.
- Should recorded prompt audio be kept after speech recognition or deleted immediately? Impact: storage schema, privacy copy, and cache behavior. Recommendation: delete after successful transcription unless the user explicitly keeps it.
- Should “Clear generation history” also delete saved audio? Impact: destructive-action wording and storage reclamation. Recommendation: yes, after a two-stage confirmation.

## Task Plan

See `TASKS.md`.
