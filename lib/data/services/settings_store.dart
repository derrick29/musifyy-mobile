import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStore {
  static const _key = 'app_settings_v1';
  static const _workflowAsset = 'assets/workflows/ace_step_1_5_turbo.json';

  Future<AppSettings> load() async {
    final preferences = await SharedPreferences.getInstance();
    final value = preferences.getString(_key);
    try {
      var settings = value == null || value.isEmpty
          ? const AppSettings()
          : AppSettings.fromJson(jsonDecode(value) as Map<String, dynamic>);
      if (settings.workflowJson.trim().isEmpty) {
        settings = settings.copyWith(
          workflowJson: await rootBundle.loadString(_workflowAsset),
          workflowName: 'Ace-Step 1.5 Turbo',
        );
      }
      return _applyDetectedBindings(settings);
    } catch (_) {
      return const AppSettings();
    }
  }

  Future<void> save(AppSettings settings) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_key, jsonEncode(settings.toJson()));
  }

  AppSettings _applyDetectedBindings(AppSettings settings) {
    try {
      final graph = jsonDecode(settings.workflowJson) as Map<String, dynamic>;
      String? encoder;
      String? latent;
      String? output;
      for (final entry in graph.entries) {
        final node = entry.value;
        if (node is! Map<String, dynamic>) continue;
        switch (node['class_type']) {
          case 'TextEncodeAceStepAudio1.5':
            encoder = entry.key;
          case 'EmptyAceStep1.5LatentAudio':
            latent = entry.key;
          case 'SaveAudioMP3':
            output = entry.key;
        }
      }
      return settings.copyWith(
        titleNodeId: settings.titleNodeId.isEmpty
            ? output ?? ''
            : settings.titleNodeId,
        titleInputKey: settings.titleInputKey.isEmpty
            ? 'filename_prefix'
            : settings.titleInputKey,
        lyricsNodeId: settings.lyricsNodeId.isEmpty
            ? encoder ?? ''
            : settings.lyricsNodeId,
        tagsNodeId: settings.tagsNodeId.isEmpty
            ? encoder ?? ''
            : settings.tagsNodeId,
        durationNodeId: settings.durationNodeId.isEmpty
            ? encoder ?? ''
            : settings.durationNodeId,
        secondaryDurationNodeId: settings.secondaryDurationNodeId.isEmpty
            ? latent ?? ''
            : settings.secondaryDurationNodeId,
        outputNodeId: settings.outputNodeId.isEmpty
            ? output ?? ''
            : settings.outputNodeId,
      );
    } catch (_) {
      return settings;
    }
  }
}
