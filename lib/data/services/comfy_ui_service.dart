import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:musifyy/core/errors/app_failure.dart';
import 'package:musifyy/core/network/network_utils.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:uuid/uuid.dart';

class ComfyOutputFile {
  const ComfyOutputFile({
    required this.filename,
    this.subfolder = '',
    this.type = 'output',
  });
  final String filename;
  final String subfolder;
  final String type;
}

class ComfyUiService {
  ComfyUiService(this._dio);
  final Dio _dio;

  String _base(String raw) {
    requireHttpUri(raw, label: 'ComfyUI URL');
    return withoutTrailingSlash(raw);
  }

  Future<ApiConnectionStatus> testConnection(String rawUrl) async {
    final stopwatch = Stopwatch()..start();
    try {
      await _dio.get<Object?>(
        '${_base(rawUrl)}/system_stats',
        options: Options(
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );
      return ApiConnectionStatus(
        kind: ApiConnectionKind.connected,
        message: 'ComfyUI is reachable',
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
        message: timeout ? 'Connection timed out' : 'Could not reach ComfyUI',
      );
    }
  }

  Map<String, dynamic> buildWorkflow(
    SongGenerationResult song,
    AppSettings settings,
  ) {
    if (settings.workflowJson.trim().isEmpty) {
      throw const ConfigurationFailure(
        'Import an Ace-Step API workflow in Settings first.',
      );
    }
    final decoded = jsonDecode(settings.workflowJson);
    if (decoded is! Map<String, dynamic>) {
      throw const ConfigurationFailure(
        'The workflow JSON must contain an object graph.',
      );
    }
    final graph = jsonDecode(jsonEncode(decoded)) as Map<String, dynamic>;
    void inject(String nodeId, String inputKey, Object value, String label) {
      if (nodeId.trim().isEmpty) return;
      final node = graph[nodeId];
      if (node is! Map<String, dynamic> ||
          node['inputs'] is! Map<String, dynamic>) {
        throw ConfigurationFailure('$label node $nodeId has no inputs map.');
      }
      (node['inputs'] as Map<String, dynamic>)[inputKey] = value;
    }

    final safeTitle = song.title
        .replaceAll(RegExp(r'[^a-zA-Z0-9 _-]'), '')
        .trim()
        .replaceAll(RegExp(r'\s+'), '-');
    inject(
      settings.titleNodeId,
      settings.titleInputKey,
      settings.titleInputKey == 'filename_prefix'
          ? 'audio/${safeTitle.isEmpty ? 'musifyy-track' : safeTitle}'
          : song.title,
      'Title',
    );
    inject(
      settings.lyricsNodeId,
      settings.lyricsInputKey,
      song.lyrics,
      'Lyrics',
    );
    inject(
      settings.tagsNodeId,
      settings.tagsInputKey,
      '${song.musicPrompt}\nTags: ${song.tags.join(', ')}',
      'Tags',
    );
    inject(
      settings.promptNodeId,
      settings.promptInputKey,
      song.musicPrompt,
      'Prompt',
    );
    inject(
      settings.durationNodeId,
      settings.durationInputKey,
      song.durationSeconds,
      'Duration',
    );
    inject(
      settings.secondaryDurationNodeId,
      settings.secondaryDurationInputKey,
      song.durationSeconds,
      'Secondary duration',
    );
    return graph;
  }

  Future<String> queue(String baseUrl, Map<String, dynamic> graph) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '${_base(baseUrl)}/prompt',
        data: {'prompt': graph, 'client_id': const Uuid().v4()},
        options: Options(
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );
      final promptId = response.data?['prompt_id']?.toString();
      if (promptId == null || promptId.isEmpty) {
        throw const ParsingFailure('ComfyUI did not return a prompt ID.');
      }
      return promptId;
    } on DioException catch (error) {
      throwDioFailure(error);
    }
  }

  Future<ComfyOutputFile> waitForOutput(
    String baseUrl,
    String promptId, {
    String? outputNodeId,
    Duration deadline = const Duration(minutes: 15),
  }) async {
    final endAt = DateTime.now().add(deadline);
    while (DateTime.now().isBefore(endAt)) {
      try {
        final response = await _dio.get<Map<String, dynamic>>(
          '${_base(baseUrl)}/history/$promptId',
          options: Options(receiveTimeout: const Duration(seconds: 20)),
        );
        final job = response.data?[promptId];
        if (job is Map<String, dynamic>) {
          final status = job['status'];
          if (status is Map && status['status_str'] == 'error') {
            throw const NetworkFailure(
              'ComfyUI reported a workflow error. Check its console for node details.',
            );
          }
          final outputs = job['outputs'];
          if (outputs is Map) {
            final candidates = outputNodeId != null && outputNodeId.isNotEmpty
                ? <dynamic>[outputs[outputNodeId]]
                : outputs.values.toList();
            for (final candidate in candidates) {
              if (candidate is! Map) continue;
              for (final key in const ['audio', 'audios', 'files']) {
                final files = candidate[key];
                if (files is List && files.isNotEmpty && files.first is Map) {
                  final file = files.first as Map;
                  final filename = file['filename']?.toString();
                  if (filename != null && filename.isNotEmpty) {
                    return ComfyOutputFile(
                      filename: filename,
                      subfolder: file['subfolder']?.toString() ?? '',
                      type: file['type']?.toString() ?? 'output',
                    );
                  }
                }
              }
            }
          }
        }
      } on DioException catch (error) {
        if (error.response?.statusCode != 404) throwDioFailure(error);
      }
      await Future<void>.delayed(const Duration(seconds: 2));
    }
    throw const TimeoutFailure(
      'Music rendering is still running. You can check again later.',
    );
  }

  String viewUrl(String baseUrl, ComfyOutputFile output) =>
      Uri.parse('${_base(baseUrl)}/view')
          .replace(
            queryParameters: {
              'filename': output.filename,
              'subfolder': output.subfolder,
              'type': output.type,
            },
          )
          .toString();
}
