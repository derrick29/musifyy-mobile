import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/features/music_generation/application/generation_controller.dart';
import 'package:musifyy/features/music_player/application/audio_player_provider.dart';

class MusicPlayerScreen extends ConsumerStatefulWidget {
  const MusicPlayerScreen({required this.songId, super.key});
  final String songId;

  @override
  ConsumerState<MusicPlayerScreen> createState() => _MusicPlayerScreenState();
}

class _MusicPlayerScreenState extends ConsumerState<MusicPlayerScreen> {
  Song? song;
  String? error;
  bool isSaved = false;

  @override
  void initState() {
    super.initState();
    _loadSong(widget.songId);
  }

  Future<void> _loadSong(String songId) async {
    final generated = ref.read(musicGenerationControllerProvider).savedSong;
    final stored = await ref.read(songRepositoryProvider).getSong(songId);
    isSaved = stored != null;
    song = stored ?? (generated?.id == songId ? generated : null);
    if (song == null) {
      if (mounted) {
        setState(() => error = 'This song is no longer in the library.');
      }
      return;
    }
    try {
      if (!await File(song!.audioFilePath).exists()) {
        throw Exception('Missing audio file');
      }
      if (mounted) {
        setState(() {});
      }
    } catch (_) {
      if (mounted) {
        setState(() => error = 'The audio file could not be loaded.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = song;
    final player = ref.watch(audioPlayerProvider);
    final activeSession = ref.watch(activeAudioSessionProvider);
    final queue = ref.watch(playbackQueueProvider);
    final isCurrentTrack =
        current != null && activeSession?.songId == current.id;
    ref.listen(activeAudioSessionProvider, (previous, next) {
      if (previous?.songId == song?.id &&
          next != null &&
          next.songId != song?.id) {
        _loadSong(next.songId);
      }
    });
    return StudioBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(isCurrentTrack ? 'Now Playing' : 'Track Preview'),
          actions: [
            if (current?.sourceType == SongSourceType.imported)
              IconButton(
                tooltip: 'Edit title',
                onPressed: () => _rename(current!),
                icon: const Icon(Icons.edit_outlined),
              ),
            if (current != null)
              IconButton(
                tooltip: 'Export audio and lyrics',
                onPressed: () => ref
                    .read(fileStorageProvider)
                    .export(
                      current.audioFilePath,
                      title: current.title,
                      lyrics: current.lyrics,
                      tags: current.tags,
                    ),
                icon: const Icon(Icons.download_rounded),
              ),
            const StudioMenuButton(),
          ],
        ),
        body: current == null
            ? error == null
                  ? const Center(child: CircularProgressIndicator())
                  : EmptyState(
                      icon: Icons.music_off,
                      title: 'Track unavailable',
                      message: error!,
                    )
            : SafeArea(
                top: false,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF260046),
                              Color(0xFF9D00FF),
                              Color(0xFF002F33),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.25),
                              blurRadius: 48,
                              spreadRadius: -12,
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.graphic_eq,
                            color: Colors.white,
                            size: 104,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),
                    Text(
                      current.title,
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    if (!isCurrentTrack && activeSession != null) ...[
                      Text(
                        '“${activeSession.title}” remains active. Press Play to switch tracks.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    if (isCurrentTrack && queue.songs.isNotEmpty) ...[
                      Text(
                        '${queue.name} • ${queue.currentIndex + 1}/${queue.songs.length}',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const SizedBox(height: 8),
                    ],
                    Text(
                      current.sourceType == SongSourceType.imported
                          ? 'Imported from your device'
                          : current.originalPrompt.isEmpty
                          ? current.musicPrompt
                          : current.originalPrompt,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    StreamBuilder<PlayerState>(
                      stream: player.playerStateStream,
                      builder: (context, snapshot) => StudioWaveform(
                        active:
                            isCurrentTrack && (snapshot.data?.playing ?? false),
                        height: 64,
                      ),
                    ),
                    StreamBuilder<Duration>(
                      stream: player.positionStream,
                      builder: (context, positionSnapshot) =>
                          StreamBuilder<Duration?>(
                            stream: player.durationStream,
                            builder: (context, durationSnapshot) {
                              final duration = isCurrentTrack
                                  ? durationSnapshot.data ??
                                        Duration(
                                          seconds: current.durationSeconds,
                                        )
                                  : Duration(seconds: current.durationSeconds);
                              final position = isCurrentTrack
                                  ? positionSnapshot.data ?? Duration.zero
                                  : Duration.zero;
                              return Column(
                                children: [
                                  Slider(
                                    value: position.inMilliseconds
                                        .clamp(
                                          0,
                                          duration.inMilliseconds == 0
                                              ? 1
                                              : duration.inMilliseconds,
                                        )
                                        .toDouble(),
                                    max:
                                        (duration.inMilliseconds == 0
                                                ? 1
                                                : duration.inMilliseconds)
                                            .toDouble(),
                                    onChanged: isCurrentTrack
                                        ? (value) => player.seek(
                                            Duration(
                                              milliseconds: value.round(),
                                            ),
                                          )
                                        : null,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(_time(position)),
                                      Text(_time(duration)),
                                    ],
                                  ),
                                ],
                              );
                            },
                          ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: isCurrentTrack
                              ? () => queue.songs.length > 1
                                    ? ref
                                          .read(playbackQueueProvider.notifier)
                                          .skipPrevious()
                                    : player.seek(Duration.zero)
                              : null,
                          icon: Icon(
                            queue.songs.length > 1
                                ? Icons.skip_previous_rounded
                                : Icons.replay_10_rounded,
                          ),
                          iconSize: 34,
                        ),
                        const SizedBox(width: 18),
                        StreamBuilder<PlayerState>(
                          stream: player.playerStateStream,
                          builder: (context, snapshot) {
                            final playerState = snapshot.data;
                            final playing =
                                isCurrentTrack &&
                                (playerState?.playing ?? false);
                            return IconButton.filled(
                              onPressed: error == null
                                  ? () => _togglePlayback(
                                      current,
                                      player,
                                      isCurrentTrack: isCurrentTrack,
                                      playerState: playerState,
                                    )
                                  : null,
                              icon: Icon(
                                playing
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                              ),
                              iconSize: 42,
                              padding: const EdgeInsets.all(18),
                            );
                          },
                        ),
                        const SizedBox(width: 18),
                        IconButton(
                          onPressed: isCurrentTrack
                              ? () async {
                                  if (queue.songs.length > 1) {
                                    await ref
                                        .read(playbackQueueProvider.notifier)
                                        .skipNext();
                                  } else {
                                    final duration = player.duration;
                                    if (duration != null) {
                                      final target =
                                          player.position +
                                          const Duration(seconds: 10);
                                      await player.seek(
                                        target > duration ? duration : target,
                                      );
                                    }
                                  }
                                }
                              : null,
                          icon: Icon(
                            queue.songs.length > 1
                                ? Icons.skip_next_rounded
                                : Icons.forward_10_rounded,
                          ),
                          iconSize: 34,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.volume_down),
                        Expanded(
                          child: StreamBuilder<double>(
                            stream: player.volumeStream,
                            initialData: player.volume,
                            builder: (context, snapshot) => Slider(
                              value: snapshot.data ?? 1,
                              onChanged: player.setVolume,
                            ),
                          ),
                        ),
                        const Icon(Icons.volume_up),
                      ],
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Autoplay next track'),
                      subtitle: Text(
                        queue.autoplayEnabled
                            ? 'Continue through the current Library or playlist queue'
                            : 'Pause when the current track ends',
                      ),
                      value: queue.autoplayEnabled,
                      onChanged: ref
                          .read(playbackQueueProvider.notifier)
                          .setAutoplay,
                    ),
                    const SizedBox(height: 18),
                    if (current.tags.isNotEmpty) ...[
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: current.tags
                            .map((tag) => Chip(label: Text(tag)))
                            .toList(),
                      ),
                      const SizedBox(height: 20),
                    ],
                    GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Lyrics',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            current.lyrics.trim().isEmpty
                                ? current.sourceType == SongSourceType.imported
                                      ? 'No lyrics are available for this imported track.'
                                      : 'No lyrics are available for this track.'
                                : current.lyrics,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  height: 1.65,
                                  color: current.lyrics.trim().isEmpty
                                      ? Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant
                                      : null,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        if (!isSaved) ...[
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () async {
                                await ref
                                    .read(songRepositoryProvider)
                                    .save(current);
                                if (mounted) {
                                  setState(() => isSaved = true);
                                }
                              },
                              icon: const Icon(Icons.save_alt),
                              label: const Text('Save'),
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final next = current.copyWith(
                                isFavorite: !current.isFavorite,
                              );
                              await ref.read(songRepositoryProvider).save(next);
                              if (mounted) {
                                setState(() {
                                  song = next;
                                  isSaved = true;
                                });
                              }
                            },
                            icon: Icon(
                              current.isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                            ),
                            label: const Text('Favorite'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => ref
                                .read(fileStorageProvider)
                                .export(
                                  current.audioFilePath,
                                  title: current.title,
                                  lyrics: current.lyrics,
                                  tags: current.tags,
                                ),
                            icon: const Icon(Icons.ios_share),
                            label: const Text('Export'),
                          ),
                        ),
                      ],
                    ),
                    if (current.sourceType == SongSourceType.generated) ...[
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () {
                          ref
                              .read(currentSongDraftProvider.notifier)
                              .state = SongGenerationResult(
                            title: current.title,
                            lyrics: current.lyrics,
                            tags: current.tags,
                            tagExplanations: current.tagExplanations,
                            tagRecommendations: current.tagRecommendations,
                            musicPrompt: current.musicPrompt,
                            genre: current.genre,
                            mood: current.mood,
                            language: current.language,
                            vocalStyle: current.vocalStyle,
                            durationSeconds: current.durationSeconds,
                          );
                          ref
                                  .read(currentOriginalPromptProvider.notifier)
                                  .state =
                              current.originalPrompt;
                          context.push('/builder');
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Regenerate from this song'),
                      ),
                    ],
                  ],
                ),
              ),
      ),
    );
  }

  static String _time(Duration value) =>
      '${value.inMinutes}:${(value.inSeconds % 60).toString().padLeft(2, '0')}';

  Future<void> _togglePlayback(
    Song selected,
    AudioPlayer player, {
    required bool isCurrentTrack,
    PlayerState? playerState,
  }) async {
    if (!isCurrentTrack) {
      await ref.read(playbackQueueProvider.notifier).playSelection(selected);
      return;
    }
    if (playerState?.processingState == ProcessingState.completed) {
      await player.seek(Duration.zero);
      await player.play();
    } else if (playerState?.playing ?? false) {
      await player.pause();
    } else {
      await player.play();
    }
  }

  Future<void> _rename(Song current) async {
    final controller = TextEditingController(text: current.title);
    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit track title'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 120,
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (title == null || title.isEmpty) return;
    final renamed = current.copyWith(title: title, updatedAt: DateTime.now());
    await ref.read(songRepositoryProvider).save(renamed);
    if (ref.read(activeAudioSessionProvider)?.songId == current.id) {
      ref
          .read(activeAudioSessionProvider.notifier)
          .activate(songId: current.id, title: title);
    }
    if (mounted) setState(() => song = renamed);
  }
}
