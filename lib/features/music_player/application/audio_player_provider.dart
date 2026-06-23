import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/data/models/models.dart';

final audioPlayerProvider = Provider<AudioPlayer>((ref) {
  final player = AudioPlayer();
  unawaited(
    AudioSession.instance.then(
      (session) => session.configure(AudioSessionConfiguration.music()),
    ),
  );
  ref.onDispose(player.dispose);
  return player;
});

class ActiveAudioSession {
  const ActiveAudioSession({required this.songId, required this.title});
  final String songId;
  final String title;
}

class ActiveAudioController extends Notifier<ActiveAudioSession?> {
  @override
  ActiveAudioSession? build() => null;

  void activate({required String songId, required String title}) {
    state = ActiveAudioSession(songId: songId, title: title);
  }

  void clear() => state = null;
}

final activeAudioSessionProvider =
    NotifierProvider<ActiveAudioController, ActiveAudioSession?>(
      ActiveAudioController.new,
    );

class PlaybackQueueSpec {
  const PlaybackQueueSpec({
    required this.songs,
    required this.initialIndex,
    required this.name,
  });
  final List<Song> songs;
  final int initialIndex;
  final String name;
}

class PreviewQueueController extends Notifier<PlaybackQueueSpec?> {
  @override
  PlaybackQueueSpec? build() => null;

  void set(PlaybackQueueSpec spec) => state = spec;
  void clear() => state = null;
}

final previewQueueProvider =
    NotifierProvider<PreviewQueueController, PlaybackQueueSpec?>(
      PreviewQueueController.new,
    );

class PlaybackQueueState {
  const PlaybackQueueState({
    this.songs = const [],
    this.currentIndex = 0,
    this.name = '',
    this.autoplayEnabled = true,
  });

  final List<Song> songs;
  final int currentIndex;
  final String name;
  final bool autoplayEnabled;

  Song? get currentSong => currentIndex >= 0 && currentIndex < songs.length
      ? songs[currentIndex]
      : null;

  PlaybackQueueState copyWith({
    List<Song>? songs,
    int? currentIndex,
    String? name,
    bool? autoplayEnabled,
  }) => PlaybackQueueState(
    songs: songs ?? this.songs,
    currentIndex: currentIndex ?? this.currentIndex,
    name: name ?? this.name,
    autoplayEnabled: autoplayEnabled ?? this.autoplayEnabled,
  );
}

class PlaybackQueueController extends Notifier<PlaybackQueueState> {
  StreamSubscription<int?>? _indexSubscription;

  @override
  PlaybackQueueState build() {
    final player = ref.watch(audioPlayerProvider);
    final autoplay =
        ref.read(settingsControllerProvider).value?.autoplayEnabled ?? true;
    _indexSubscription = player.currentIndexStream.listen((index) {
      scheduleMicrotask(() async {
        if (index == null || index < 0 || index >= state.songs.length) return;
        final previous = state.currentIndex;
        state = state.copyWith(currentIndex: index);
        final song = state.songs[index];
        ref
            .read(activeAudioSessionProvider.notifier)
            .activate(songId: song.id, title: song.title);
        if (!state.autoplayEnabled && index != previous) {
          await player.pause();
        }
      });
    });
    ref.onDispose(() => _indexSubscription?.cancel());
    return PlaybackQueueState(autoplayEnabled: autoplay);
  }

  Future<void> playSelection(Song song) async {
    final preview = ref.read(previewQueueProvider);
    if (state.autoplayEnabled && preview != null) {
      final index = preview.songs.indexWhere((item) => item.id == song.id);
      if (index >= 0) {
        await playQueue(preview.songs, initialIndex: index, name: preview.name);
        return;
      }
    }
    await playQueue([song], initialIndex: 0, name: song.title);
  }

  Future<void> playQueue(
    List<Song> songs, {
    int initialIndex = 0,
    required String name,
  }) async {
    if (songs.isEmpty) return;
    final safeIndex = initialIndex < 0
        ? 0
        : initialIndex >= songs.length
        ? songs.length - 1
        : initialIndex;
    final queue = List<Song>.unmodifiable(songs);
    state = state.copyWith(songs: queue, currentIndex: safeIndex, name: name);
    final selected = queue[safeIndex];
    ref
        .read(activeAudioSessionProvider.notifier)
        .activate(songId: selected.id, title: selected.title);
    final player = ref.read(audioPlayerProvider);
    await player.setAudioSources(
      queue.map(_sourceForSong).toList(growable: false),
      initialIndex: safeIndex,
      initialPosition: Duration.zero,
    );
    await player.setLoopMode(LoopMode.off);
    await player.play();
  }

  Future<void> skipNext() async {
    final next = state.currentIndex + 1;
    if (next >= state.songs.length) return;
    await ref.read(audioPlayerProvider).seek(Duration.zero, index: next);
    await ref.read(audioPlayerProvider).play();
  }

  Future<void> skipPrevious() async {
    final previous = state.currentIndex - 1;
    if (previous < 0) {
      await ref.read(audioPlayerProvider).seek(Duration.zero);
      return;
    }
    await ref.read(audioPlayerProvider).seek(Duration.zero, index: previous);
    await ref.read(audioPlayerProvider).play();
  }

  Future<void> setAutoplay(bool value) async {
    state = state.copyWith(autoplayEnabled: value);
    final settings = ref.read(settingsControllerProvider).value;
    if (settings != null) {
      await ref
          .read(settingsControllerProvider.notifier)
          .saveSettings(settings.copyWith(autoplayEnabled: value));
    }
  }

  AudioSource _sourceForSong(Song song) => AudioSource.uri(
    Uri.file(song.audioFilePath),
    tag: MediaItem(
      id: song.id,
      album: state.name.isEmpty ? 'Musifyy' : state.name,
      title: song.title,
      duration: song.durationSeconds > 0
          ? Duration(seconds: song.durationSeconds)
          : null,
    ),
  );
}

final playbackQueueProvider =
    NotifierProvider<PlaybackQueueController, PlaybackQueueState>(
      PlaybackQueueController.new,
    );
