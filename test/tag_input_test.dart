import 'package:flutter_test/flutter_test.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/features/create_music/application/create_music_controller.dart';

void main() {
  test('unified tags are trimmed, deduplicated, and keep paste order', () {
    expect(
      parseCommaSeparatedTags(
        ' neo-soul, Warm, brushed drums, neo-soul, , female chorus ',
      ),
      ['neo-soul', 'Warm', 'brushed drums', 'female chorus'],
    );
  });

  test('new recommendations append without changing editable song fields', () {
    const song = SongGenerationResult(
      title: 'Original title',
      lyrics: 'Original lyrics',
      tags: ['user tag'],
      tagRecommendations: [
        TagRecommendation(description: 'First', tags: ['first tag']),
      ],
      musicPrompt: 'Original prompt',
    );
    const recommendation = TagRecommendation(
      description: 'Second',
      tags: ['second tag'],
    );

    final merged = appendTagRecommendation(song, recommendation);

    expect(merged.title, song.title);
    expect(merged.lyrics, song.lyrics);
    expect(merged.tags, song.tags);
    expect(merged.musicPrompt, song.musicPrompt);
    expect(merged.tagRecommendations, [
      ...song.tagRecommendations,
      recommendation,
    ]);
    expect(merged.tagExplanations['second tag'], 'Second');
  });

  test('a recommendation batch appends all bundles without changing tags', () {
    const song = SongGenerationResult(
      title: 'Original title',
      lyrics: 'Original lyrics',
      tags: ['user tag'],
      musicPrompt: 'Original prompt',
    );
    final recommendations = List.generate(
      10,
      (index) => TagRecommendation(
        description: 'Direction ${index + 1}',
        tags: ['style ${index + 1}', 'texture ${index + 1}'],
      ),
    );

    final merged = appendTagRecommendations(song, recommendations);

    expect(merged.tags, song.tags);
    expect(merged.tagRecommendations, hasLength(10));
    expect(merged.tagRecommendations, recommendations);
    expect(merged.tagExplanations['style 10'], 'Direction 10');
  });
}
