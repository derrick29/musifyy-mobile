import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:musifyy/core/errors/app_failure.dart';
import 'package:musifyy/core/network/network_utils.dart';
import 'package:musifyy/data/models/models.dart';

class LmStudioService {
  LmStudioService(this._dio);

  final Dio _dio;

  String _completionUrl(String raw) {
    requireHttpUri(raw, label: 'LM Studio URL');
    final normalized = withoutTrailingSlash(raw);
    if (normalized.endsWith('/chat/completions')) return normalized;
    if (normalized.endsWith('/v1')) return '$normalized/chat/completions';
    return '$normalized/v1/chat/completions';
  }

  Future<ApiConnectionStatus> testConnection(AppSettings settings) async {
    final stopwatch = Stopwatch()..start();
    try {
      await _dio.post<Object?>(
        _completionUrl(settings.lmStudioUrl),
        data: {
          'model': settings.lmStudioModel,
          'messages': const [
            {'role': 'user', 'content': 'Reply with only: OK'},
          ],
          'max_tokens': 8,
          'temperature': 0,
        },
        options: Options(
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 20),
        ),
      );
      return ApiConnectionStatus(
        kind: ApiConnectionKind.connected,
        message: 'LM Studio is reachable',
        latencyMs: stopwatch.elapsedMilliseconds,
      );
    } on ConfigurationFailure catch (error) {
      return ApiConnectionStatus(
        kind: ApiConnectionKind.invalid,
        message: error.message,
      );
    } on DioException catch (error) {
      final timeout =
          error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout;
      return ApiConnectionStatus(
        kind: timeout
            ? ApiConnectionKind.timedOut
            : ApiConnectionKind.unreachable,
        message: timeout ? 'Connection timed out' : 'Could not reach LM Studio',
      );
    }
  }

  Future<SongGenerationResult> generate(
    SongGenerationRequest request,
    AppSettings settings,
  ) async {
    if (request.prompt.trim().isEmpty &&
        (request.currentLyrics ?? '').trim().isEmpty) {
      throw const ConfigurationFailure('Enter a song idea or lyrics first.');
    }
    try {
      final response = await withTransientRetry(
        () => _dio.post<Map<String, dynamic>>(
          _completionUrl(settings.lmStudioUrl),
          data: {
            'model': settings.lmStudioModel,
            'messages': [
              {'role': 'system', 'content': _systemPrompt(request.operation)},
              {'role': 'user', 'content': _userPrompt(request)},
            ],
            'temperature': request.operation == GenerationOperation.generate
                ? 0.8
                : 0.55,
            'max_tokens': 4096,
          },
          options: Options(
            contentType: Headers.jsonContentType,
            connectTimeout: const Duration(seconds: 15),
            sendTimeout: const Duration(seconds: 20),
            receiveTimeout: const Duration(minutes: 3),
          ),
        ),
      );
      final content = response.data?['choices'] is List
          ? ((response.data!['choices'] as List).first
                as Map<String, dynamic>)['message']
          : null;
      final raw = content is Map<String, dynamic> ? content['content'] : null;
      if (raw is Map<String, dynamic>) return _validated(raw, request);
      if (raw is! String || raw.trim().isEmpty) {
        throw const ParsingFailure('LM Studio returned no song data.');
      }
      return _validated(extractJsonObject(raw), request);
    } on DioException catch (error) {
      throwDioFailure(error);
    }
  }

  Future<List<TagRecommendation>> generateMoreTags({
    required SongGenerationResult song,
    required String originalPrompt,
    required AppSettings settings,
  }) async {
    final excludedTags = <String>{
      ...song.tags,
      ...song.tagRecommendations.expand(
        (recommendation) => recommendation.tags,
      ),
    };
    try {
      final response = await withTransientRetry(
        () => _dio.post<Map<String, dynamic>>(
          _completionUrl(settings.lmStudioUrl),
          data: {
            'model': settings.lmStudioModel,
            'messages': [
              {'role': 'system', 'content': _moreTagsSystemPrompt},
              {
                'role': 'user',
                'content': _moreTagsUserPrompt(
                  song: song,
                  originalPrompt: originalPrompt,
                  excludedTags: excludedTags,
                ),
              },
            ],
            'temperature': 0.85,
            'max_tokens': 2048,
          },
          options: Options(
            contentType: Headers.jsonContentType,
            connectTimeout: const Duration(seconds: 15),
            sendTimeout: const Duration(seconds: 20),
            receiveTimeout: const Duration(minutes: 3),
          ),
        ),
      );
      final content = response.data?['choices'] is List
          ? ((response.data!['choices'] as List).first
                as Map<String, dynamic>)['message']
          : null;
      final raw = content is Map<String, dynamic> ? content['content'] : null;
      final json = switch (raw) {
        Map<String, dynamic> value => value,
        String value when value.trim().isNotEmpty => extractJsonObject(value),
        _ => throw const ParsingFailure(
          'LM Studio returned no tag recommendations.',
        ),
      };
      return _validateMoreTags(json);
    } on DioException catch (error) {
      throwDioFailure(error);
    }
  }

  List<TagRecommendation> _validateMoreTags(Map<String, dynamic> json) {
    final rawRecommendations = json['recommendations'];
    if (rawRecommendations is! List || rawRecommendations.length != 10) {
      throw const ParsingFailure(
        'LM Studio must return exactly 10 tag recommendations. Try again.',
      );
    }
    final recommendations = <TagRecommendation>[];
    final seenCombinations = <String>{};
    for (var index = 0; index < rawRecommendations.length; index++) {
      final rawRecommendation = rawRecommendations[index];
      if (rawRecommendation is! Map) {
        throw ParsingFailure(
          'Tag recommendation ${index + 1} has an invalid format.',
        );
      }
      final recommendation = Map<String, dynamic>.from(rawRecommendation);
      final description =
          recommendation['description']?.toString().trim() ?? '';
      final rawTags = switch (recommendation['tags']) {
        List<dynamic> values => values.map((value) => value.toString()),
        String values => values.split(','),
        _ => const Iterable<String>.empty(),
      };
      final seenTags = <String>{};
      final tags = <String>[];
      for (final rawTag in rawTags) {
        final tag = rawTag.trim();
        if (tag.isEmpty || !seenTags.add(tag.toLowerCase())) continue;
        tags.add(tag);
      }
      if (description.isEmpty || tags.length < 2) {
        throw ParsingFailure(
          'Tag recommendation ${index + 1} needs a description and at least 2 tags.',
        );
      }
      final combinationKey = tags.map((tag) => tag.toLowerCase()).toList()
        ..sort();
      if (!seenCombinations.add(combinationKey.join('|'))) {
        throw ParsingFailure(
          'LM Studio returned duplicate tag combinations. Try again.',
        );
      }
      recommendations.add(
        TagRecommendation(description: description, tags: tags),
      );
    }
    return recommendations;
  }

  SongGenerationResult _validated(
    Map<String, dynamic> json,
    SongGenerationRequest request,
  ) {
    try {
      final normalized = Map<String, dynamic>.from(json);
      normalized['tags'] = switch (normalized['tags']) {
        List<dynamic> tags => tags.map((item) => item.toString()).toList(),
        String tags =>
          tags
              .split(',')
              .map((item) => item.trim())
              .where((item) => item.isNotEmpty)
              .toList(),
        _ => <String>[],
      };
      final legacyRecommendedTags = (normalized['tags'] as List<String>)
          .map((tag) => tag.trim())
          .where((tag) => tag.isNotEmpty)
          .toSet();
      final fallbackTags = <String>{
        ...request.genres,
        ...request.moods,
        'dynamic arrangement',
        'studio quality',
      }.where((tag) => tag.trim().isNotEmpty);
      final customTags = request.currentTags
          .map((tag) => tag.trim())
          .where((tag) => tag.isNotEmpty)
          .toSet();
      final recommendations = <Map<String, dynamic>>[];
      final rawRecommendations = normalized['tag_recommendations'];
      if (rawRecommendations is List) {
        for (final item in rawRecommendations) {
          if (item is! Map) continue;
          final tags = switch (item['tags']) {
            List<dynamic> values =>
              values
                  .map((value) => value.toString().trim())
                  .where((value) => value.isNotEmpty)
                  .toSet(),
            String values =>
              values
                  .split(',')
                  .map((value) => value.trim())
                  .where((value) => value.isNotEmpty)
                  .toSet(),
            _ => <String>{},
          };
          if (tags.isNotEmpty) {
            recommendations.add({
              'description':
                  item['description']?.toString().trim().isNotEmpty == true
                  ? item['description'].toString().trim()
                  : 'A balanced production direction based on your song idea.',
              'tags': tags.toList(),
            });
          }
        }
      }
      if (recommendations.isEmpty) {
        final tags = <String>{...legacyRecommendedTags, ...fallbackTags};
        recommendations.add({
          'description':
              'A cohesive production direction based on your song idea and tags.',
          'tags': tags.toList(),
        });
      }
      final recommendedTags = recommendations
          .expand((item) => (item['tags'] as List<dynamic>).cast<String>())
          .toSet();
      normalized['tag_recommendations'] = recommendations;
      normalized['tags'] = <String>{...customTags, ...recommendedTags}.toList();
      final explanations = <String, String>{};
      for (final tag in customTags) {
        explanations[tag] ??= 'Custom tag supplied by you.';
      }
      for (final recommendation in recommendations) {
        final description = recommendation['description'].toString();
        for (final tag in recommendation['tags'] as List<dynamic>) {
          explanations[tag.toString()] = description;
        }
      }
      normalized['tag_explanations'] = explanations;
      normalized['duration_seconds'] = switch (normalized['duration_seconds']) {
        int value => value,
        num value => value.round(),
        String value => int.tryParse(value) ?? 180,
        _ => 180,
      };
      normalized['music_prompt'] ??= normalized['prompt'] ?? '';
      if ((request.currentTitle ?? '').trim().isNotEmpty) {
        normalized['title'] = request.currentTitle!.trim();
      }
      final result = SongGenerationResult.fromJson(normalized);
      if (result.title.trim().isEmpty || result.lyrics.trim().isEmpty) {
        throw const ParsingFailure(
          'The model response is missing a title or lyrics.',
        );
      }
      return result.copyWith(
        durationSeconds: result.durationSeconds.clamp(30, 600),
      );
    } on AppFailure {
      rethrow;
    } catch (error) {
      throw ParsingFailure(
        'The model response did not match the song schema.',
        error,
      );
    }
  }

  String _systemPrompt(GenerationOperation operation) =>
      '''
You are Musifyy's professional songwriting engine. ${operation.name} the supplied song material.
Return one JSON object only, without Markdown or commentary, using exactly these keys:
{"title":"","lyrics":"","tags":["tag"],"tag_recommendations":[{"description":"brief production direction","tags":["tag"]}],"music_prompt":"","genre":"","mood":"","language":"","vocal_style":"","duration_seconds":180}
Write complete, original lyrics with clear section labels. Never quote or imitate an existing song. Return cohesive tag combinations with one brief description explaining each combined sound. Include every relevant concise tag needed to describe the music: there is no minimum or maximum tag count, and tags must never be truncated merely to fit a count. Preserve every custom tag and exact user-supplied title. Leave vocal_style empty unless the user's idea explicitly requests a vocal type or performance. The music_prompt must combine the description, recommended tags, instrumentation, language, mood, and only explicitly requested vocal guidance into a detailed Ace-Step caption.
''';

  String _userPrompt(SongGenerationRequest request) {
    final vocalGuidance = request.vocalStyle.trim().isEmpty
        ? ''
        : 'Vocal style: ${request.vocalStyle.trim()}\n';
    return '''
Operation: ${request.operation.name}
Idea: ${request.prompt}
Language: ${request.language}
${vocalGuidance}Duration: ${request.durationSeconds} seconds
User-supplied/current title (preserve exactly when non-empty): ${request.currentTitle ?? ''}
Current lyrics:\n${request.currentLyrics ?? ''}
Tags (preserve and supplement): ${request.currentTags.join(', ')}
''';
  }

  static const _moreTagsSystemPrompt = '''
You are Musifyy's music-tag recommendation engine.
Return one JSON object only, without Markdown or commentary, using exactly these keys:
{"recommendations":[{"description":"brief description of how this combination will sound","tags":["tag 1","tag 2","tag 3"]}]}
Return exactly 10 distinct recommendation objects. Every recommendation must contain at least 2 concise music-production tags and one non-empty brief sound description. Treat each tag list as a cohesive musical direction, not as unrelated keywords. Tags can describe genre, mood, instrumentation, vocals, rhythm, texture, era, or production style. Do not rewrite the song, lyrics, title, or music prompt.
''';

  String _moreTagsUserPrompt({
    required SongGenerationResult song,
    required String originalPrompt,
    required Set<String> excludedTags,
  }) =>
      '''
Song idea: $originalPrompt
Title: ${song.title}
Lyrics:\n${song.lyrics}
Music prompt: ${song.musicPrompt}
Current and previously recommended tags to exclude: ${excludedTags.join(', ')}
Generate exactly 10 distinct tag-combination recommendations that complement this song. Each recommendation must have its own description of how the music will sound and its own list of 2 or more tags. Favor fresh combinations instead of repeating the existing recommendations.
''';
}

Map<String, dynamic> extractJsonObject(String raw) {
  final trimmed = raw.trim();
  try {
    final decoded = jsonDecode(trimmed);
    if (decoded is Map<String, dynamic>) return decoded;
    if (decoded is String) return extractJsonObject(decoded);
  } catch (_) {}

  final fence = RegExp(
    r'```(?:json)?\s*([\s\S]*?)```',
    caseSensitive: false,
  ).firstMatch(trimmed);
  if (fence != null) {
    try {
      final decoded = jsonDecode(fence.group(1)!.trim());
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {}
  }

  var depth = 0;
  var inString = false;
  var escaped = false;
  var start = -1;
  for (var index = 0; index < trimmed.length; index++) {
    final character = trimmed[index];
    if (escaped) {
      escaped = false;
      continue;
    }
    if (character == r'\' && inString) {
      escaped = true;
      continue;
    }
    if (character == '"') {
      inString = !inString;
      continue;
    }
    if (inString) continue;
    if (character == '{') {
      if (depth == 0) start = index;
      depth++;
    } else if (character == '}') {
      depth--;
      if (depth == 0 && start >= 0) {
        try {
          final decoded = jsonDecode(trimmed.substring(start, index + 1));
          if (decoded is Map<String, dynamic>) return decoded;
        } catch (_) {}
      }
    }
  }
  throw const ParsingFailure(
    'Could not find a complete JSON object in the model response.',
  );
}
