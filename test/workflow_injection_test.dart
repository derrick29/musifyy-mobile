import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musifyy/core/errors/app_failure.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/data/services/comfy_ui_service.dart';

void main() {
  final service = ComfyUiService(Dio());
  const song = SongGenerationResult(
    title: 'Sa Gabi',
    lyrics: '[Verse]\nTahimik ang mundo',
    tags: ['rnb', 'mellow'],
    musicPrompt: 'mellow modern R&B',
    durationSeconds: 180,
  );

  test('injects configured values without mutating source JSON', () {
    final source = {
      '1': {
        'inputs': {'text': 'old'},
        'class_type': 'TextNode',
      },
      '2': {
        'inputs': {'tags': 'old'},
        'class_type': 'TextNode',
      },
      '3': {
        'inputs': {'duration': 120},
        'class_type': 'Encoder',
      },
      '4': {
        'inputs': {'seconds': 120},
        'class_type': 'Latent',
      },
      '5': {
        'inputs': {'filename_prefix': 'audio/old'},
        'class_type': 'SaveAudioMP3',
      },
    };
    final settings = AppSettings(
      workflowJson: jsonEncode(source),
      lyricsNodeId: '1',
      lyricsInputKey: 'text',
      tagsNodeId: '2',
      tagsInputKey: 'tags',
      durationNodeId: '3',
      durationInputKey: 'duration',
      secondaryDurationNodeId: '4',
      secondaryDurationInputKey: 'seconds',
      titleNodeId: '5',
      titleInputKey: 'filename_prefix',
    );

    final result = service.buildWorkflow(song, settings);
    expect((result['1'] as Map)['inputs']['text'], contains('Tahimik'));
    expect(
      (result['2'] as Map)['inputs']['tags'],
      contains('mellow modern R&B'),
    );
    expect((result['2'] as Map)['inputs']['tags'], contains('rnb, mellow'));
    expect((result['3'] as Map)['inputs']['duration'], 180);
    expect((result['4'] as Map)['inputs']['seconds'], 180);
    expect((result['5'] as Map)['inputs']['filename_prefix'], 'audio/Sa-Gabi');
    expect((source['1']!['inputs'] as Map)['text'], 'old');
  });

  test('rejects missing bound nodes', () {
    final settings = AppSettings(
      workflowJson: jsonEncode(<String, dynamic>{}),
      lyricsNodeId: '404',
    );
    expect(
      () => service.buildWorkflow(song, settings),
      throwsA(isA<ConfigurationFailure>()),
    );
  });
}
