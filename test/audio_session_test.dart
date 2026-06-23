import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/features/music_player/application/audio_player_provider.dart';

void main() {
  test('active audio identity remains stable until an explicit switch', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(activeAudioSessionProvider), isNull);
    container
        .read(activeAudioSessionProvider.notifier)
        .activate(songId: 'song-a', title: 'Song A');

    expect(container.read(activeAudioSessionProvider)?.songId, 'song-a');
    expect(container.read(activeAudioSessionProvider)?.title, 'Song A');
  });

  test('queue state exposes the current song and autoplay preference', () {
    final now = DateTime.utc(2026, 6, 21);
    final songs = ['a', 'b']
        .map(
          (id) => Song(
            id: id,
            title: id.toUpperCase(),
            lyrics: '',
            audioFilePath: '/$id.mp3',
            createdAt: now,
            updatedAt: now,
          ),
        )
        .toList();
    final state = PlaybackQueueState(
      songs: songs,
      currentIndex: 1,
      name: 'Test queue',
      autoplayEnabled: false,
    );

    expect(state.currentSong?.id, 'b');
    expect(state.autoplayEnabled, isFalse);
  });
}
