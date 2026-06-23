import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musifyy/core/errors/app_failure.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/data/services/lm_studio_service.dart';

void main() {
  test(
    'preserves custom input and every generated recommendation tag',
    () async {
      final adapter = _SongResponseAdapter();
      final dio = Dio()..httpClientAdapter = adapter;
      final service = LmStudioService(dio);
      final result = await service.generate(
        const SongGenerationRequest(
          prompt: 'Warm neo-soul with a lazy live groove',
          currentTitle: 'My Own Title',
          currentTags: ['Neo-Soul', 'Warm', 'custom guitar'],
        ),
        const AppSettings(
          lmStudioUrl: 'http://studio.local:1234',
          lmStudioModel: 'test-model',
        ),
      );

      expect(result.title, 'My Own Title');
      expect(result.tags, contains('custom guitar'));
      expect(result.tagRecommendations, isNotEmpty);
      expect(result.tagRecommendations.first.tags, [
        'neo-soul',
        'live drums',
        'warm bass',
        'rhodes piano',
        'laid-back pocket',
        'soulful vocals',
      ]);
      expect(result.tagRecommendations.first.description, isNotEmpty);
      expect(adapter.userPrompt, isNot(contains('Vocal style:')));
      expect(adapter.userPrompt, isNot(contains('Genres:')));
      expect(adapter.userPrompt, isNot(contains('Moods:')));
      expect(
        adapter.userPrompt,
        contains(
          'Tags (preserve and supplement): Neo-Soul, Warm, custom guitar',
        ),
      );
    },
  );

  test('generates exactly 10 tag-combination recommendations', () async {
    final recommendations = List.generate(
      10,
      (index) => {
        'description': 'Sound direction ${index + 1}',
        'tags': ['style ${index + 1}', 'texture ${index + 1}', 'instrument'],
      },
    );
    final adapter = _MoreTagsResponseAdapter(recommendations);
    final dio = Dio()..httpClientAdapter = adapter;
    final service = LmStudioService(dio);

    final result = await service.generateMoreTags(
      song: const SongGenerationResult(
        title: 'Night Drive',
        lyrics: '[Verse]\nCity lights',
        tags: ['existing tag'],
        tagRecommendations: [
          TagRecommendation(
            description: 'Earlier ideas',
            tags: ['previous tag'],
          ),
        ],
        musicPrompt: 'Warm nocturnal soul',
      ),
      originalPrompt: 'A reflective drive through the city',
      settings: const AppSettings(
        lmStudioUrl: 'http://studio.local:1234',
        lmStudioModel: 'test-model',
      ),
    );

    expect(result, hasLength(10));
    expect(result.first.description, 'Sound direction 1');
    expect(result.first.tags, ['style 1', 'texture 1', 'instrument']);
    expect(result.last.description, 'Sound direction 10');
    expect(
      adapter.userPrompt,
      contains('exactly 10 distinct tag-combination recommendations'),
    );
  });

  test(
    'rejects a response with fewer than 10 recommendation bundles',
    () async {
      final adapter = _MoreTagsResponseAdapter([
        {
          'description': 'Only one direction',
          'tags': ['one', 'two'],
        },
      ]);
      final dio = Dio()..httpClientAdapter = adapter;
      final service = LmStudioService(dio);

      expect(
        () => service.generateMoreTags(
          song: const SongGenerationResult(
            title: 'Song',
            lyrics: 'Lyrics',
            musicPrompt: 'Prompt',
          ),
          originalPrompt: 'Idea',
          settings: const AppSettings(
            lmStudioUrl: 'http://studio.local:1234',
            lmStudioModel: 'test-model',
          ),
        ),
        throwsA(isA<ParsingFailure>()),
      );
    },
  );

  test('rejects an incomplete recommendation bundle', () {
    final adapter = _MoreTagsResponseAdapter(
      List.generate(
        10,
        (index) => {
          'description': index == 4 ? '' : 'Direction ${index + 1}',
          'tags': index == 6
              ? ['single tag']
              : ['style ${index + 1}', 'texture ${index + 1}'],
        },
      ),
    );
    final dio = Dio()..httpClientAdapter = adapter;
    final service = LmStudioService(dio);

    expect(
      () => service.generateMoreTags(
        song: const SongGenerationResult(
          title: 'Song',
          lyrics: 'Lyrics',
          musicPrompt: 'Prompt',
        ),
        originalPrompt: 'Idea',
        settings: const AppSettings(
          lmStudioUrl: 'http://studio.local:1234',
          lmStudioModel: 'test-model',
        ),
      ),
      throwsA(isA<ParsingFailure>()),
    );
  });
}

class _SongResponseAdapter implements HttpClientAdapter {
  String? userPrompt;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final data = options.data as Map<String, dynamic>;
    final messages = data['messages'] as List<dynamic>;
    userPrompt = (messages.last as Map<String, dynamic>)['content'] as String;
    return ResponseBody.fromString(
      jsonEncode({
        'choices': [
          {
            'message': {
              'content': jsonEncode({
                'title': 'Ignored AI Title',
                'lyrics': '[Verse]\nLet it breathe',
                'tags': ['neo-soul', 'live drums'],
                'tag_recommendations': [
                  {
                    'description':
                        'Warm live instrumentation with a relaxed pocket.',
                    'tags': [
                      'neo-soul',
                      'live drums',
                      'warm bass',
                      'rhodes piano',
                      'laid-back pocket',
                      'soulful vocals',
                    ],
                  },
                ],
                'music_prompt': 'warm neo-soul with live drums',
                'genre': 'Neo-Soul',
                'mood': 'Warm',
                'language': 'English',
                'vocal_style': 'Soulful vocal',
                'duration_seconds': 180,
              }),
            },
          },
        ],
      }),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _MoreTagsResponseAdapter implements HttpClientAdapter {
  _MoreTagsResponseAdapter(this.recommendations);

  final List<Map<String, Object>> recommendations;
  String? userPrompt;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final data = options.data as Map<String, dynamic>;
    final messages = data['messages'] as List<dynamic>;
    userPrompt = (messages.last as Map<String, dynamic>)['content'] as String;
    return ResponseBody.fromString(
      jsonEncode({
        'choices': [
          {
            'message': {
              'content': jsonEncode({'recommendations': recommendations}),
            },
          },
        ],
      }),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
