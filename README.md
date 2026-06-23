# Musifyy

Musifyy is a local-first Flutter app that turns typed or spoken ideas into lyrics,
music metadata, and original audio using user-managed LM Studio and ComfyUI
servers. Generated tracks remain available offline in a Drift/SQLite library.

## Architecture

- Flutter + Riverpod + go_router for presentation and application state
- Dio services for LM Studio and ComfyUI
- Freezed/json_serializable immutable models
- Drift/SQLite for generated/imported songs, lyrics, metadata, favorites, drafts, and playlists
- Private application documents storage for managed audio files
- just_audio + just_audio_background for playback, lock-screen/Control Center controls, and Android media notifications; speech_to_text and microphone permissions for voice input
- Native share/document destination UI for user-owned audio and lyrics exports

Audio is never stored as a SQLite BLOB. **Save to Library** keeps a managed private
copy; **Export** creates an independent user-owned copy that library deletion does
not touch.

## Local setup

1. Install Flutter 3.44+ and its Android/iOS platform prerequisites.
2. Run `flutter pub get`.
3. Run `dart run build_runner build` after model or Drift schema changes.
4. Run `flutter analyze` and `flutter test`.
5. Run `flutter run` on a physical device or simulator.

The current workstation must also have:

- Android Studio/Android SDK configured through `ANDROID_HOME` for APK builds.
- Full Xcode selected with `sudo xcode-select -s /Applications/Xcode.app/Contents/Developer` for iOS builds.

## API configuration

Open Settings in Musifyy and configure endpoints. No IP address or secret is built
into the app.

LM Studio accepts either a server/base URL or a complete chat-completions URL:

```text
http://YOUR_WORKSTATION_IP:1234
http://YOUR_WORKSTATION_IP:1234/v1/chat/completions
```

ComfyUI expects its base URL:

```text
http://YOUR_WORKSTATION_IP:8188
```

The phone and workstation must be on the same Wi-Fi. Bind the desktop services to
the LAN as appropriate and allow their ports through the workstation firewall.
Plain HTTP is suitable for a trusted local network; remote deployments should use
HTTPS.

## Ace-Step workflow

Musifyy bundles the supplied Ace-Step 1.5 Turbo API workflow and configures it on
first launch. Its automatic bindings are:

- `94.lyrics`: generated or edited lyrics
- `94.tags`: detailed music prompt plus recommended and custom tags
- `94.duration`: requested duration in seconds
- `98.seconds`: the same duration for the latent audio
- `104.filename_prefix`: sanitized user/AI title under `audio/`
- `104`: selected output node

Users can still import another **API-format** workflow from Settings. Musifyy
auto-detects known Ace-Step encoder, latent-audio, and MP3 output node types, and
the bindings remain editable.

Create Music accepts an optional title, explicit duration, and one comma-separated
Tags field for all genre, mood, instrumentation, and production guidance. LM Studio
preserves those values and returns cohesive recommendation bundles. Every bundle
has a short combined-sound description and an unrestricted number of relevant tags.
Song Builder keeps that single Tags field editable and provides a copy button for
each bundle; genre and mood are not separate inputs. Its **Generate 10 tag
recommendations** action adds 10 separate copyable tag combinations, each with
its own brief sound description, without changing the editable Tags field or
replacing earlier bundles.

Lyrics generation is single-flight across Create and Lyrics Studio. Their input
fields lock until the current LM request finishes. Music rendering is also
single-flight: the app-level ComfyUI job continues while navigating or playing a
saved song, and a persistent status pill opens the live Generation Progress page.

The player tracks the viewed song separately from the active audio session.
Opening a Library card never loads or autoplays it; reopening the active song
preserves playback position. Pressing Play on a different preview is the only
action that switches the global player to that track.

Library playlists are stored locally in SQLite. Songs can belong to multiple
playlists without duplicating their audio files. Playing visible Library results
or a playlist creates an ordered queue; the persisted Autoplay preference advances
to the next track and is available in both Settings and the player.

Library **Import audio** offers **Files** (including iCloud Drive and installed
document providers) plus **Music Library** on iOS for locally available non-DRM
tracks. It accepts MP3, WAV, M4A, AAC, FLAC, OGG, and Opus files. Musifyy asks for an editable title, copies the audio
atomically into its private managed storage, and stores it with blank lyrics and
an Imported label. Imported tracks work with favorites, playlists, queues,
background playback, export, title editing, and safe deletion just like generated
tracks.

Playback continues when Musifyy is backgrounded or the screen is locked. iOS
exposes controls through Control Center/lock screen; Android uses a media
foreground service and notification. Phone calls, navigation prompts, and other
system audio interruptions are handled through the platform music audio session.

For a custom workflow, configure the node ID and input key for:

- Lyrics
- Tags
- Music prompt
- Duration (optional)
- A second latent duration input when the graph has one
- Title/filename prefix
- Audio output node (optional; Musifyy otherwise scans outputs)

Musifyy validates bindings, deep-copies the graph, injects song values, queues
`POST /prompt`, polls `GET /history/{prompt_id}`, and retrieves the audio through
`GET /view`.

## Builds

```bash
flutter build apk --release
flutter build ios --no-codesign
```

## Install for personal use
```
flutter devices
flutter clean
flutter pub get
flutter run --release -d YOUR_DEVICE_ID
```

For a signed Android release, create `android/key.properties` with `storeFile`,
`storePassword`, `keyAlias`, and `keyPassword`. Keystores and that file are already
excluded from version control; no signing secret belongs in source code.

For personal iOS signing, open `ios/Runner.xcworkspace`, select the Runner target,
choose your personal Team under Signing & Capabilities, connect a registered
device, and build/run. Replace the provisional `com.musifyy.musifyy` bundle ID if
your signing account requires a unique identifier.

## Privacy and storage

- Prompts, lyrics, workflows, and audio stay on the device and configured servers.
- Production logs do not print content or complete workflow payloads.
- Clearing cache removes only temporary exports and partial downloads.
- Clearing history removes SQLite records and Musifyy-managed private audio.
- Files explicitly exported by the user remain outside Musifyy's lifecycle.

The product and technical planning package lives in [`prd-pop/`](prd-pop/).
