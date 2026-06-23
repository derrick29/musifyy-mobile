// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TagRecommendation _$TagRecommendationFromJson(Map<String, dynamic> json) =>
    _TagRecommendation(
      description: json['description'] as String,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
    );

Map<String, dynamic> _$TagRecommendationToJson(_TagRecommendation instance) =>
    <String, dynamic>{
      'description': instance.description,
      'tags': instance.tags,
    };

_Song _$SongFromJson(Map<String, dynamic> json) => _Song(
  id: json['id'] as String,
  title: json['title'] as String,
  lyrics: json['lyrics'] as String,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  tagExplanations:
      (json['tagExplanations'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  tagRecommendations:
      (json['tagRecommendations'] as List<dynamic>?)
          ?.map((e) => TagRecommendation.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TagRecommendation>[],
  genre: json['genre'] as String? ?? '',
  mood: json['mood'] as String? ?? '',
  language: json['language'] as String? ?? '',
  vocalStyle: json['vocalStyle'] as String? ?? '',
  originalPrompt: json['originalPrompt'] as String? ?? '',
  musicPrompt: json['musicPrompt'] as String? ?? '',
  audioFilePath: json['audioFilePath'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isFavorite: json['isFavorite'] as bool? ?? false,
  durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 180,
  generationPromptId: json['generationPromptId'] as String?,
  workflowName: json['workflowName'] as String?,
  sourceType:
      $enumDecodeNullable(_$SongSourceTypeEnumMap, json['sourceType']) ??
      SongSourceType.generated,
  originalFileName: json['originalFileName'] as String?,
);

Map<String, dynamic> _$SongToJson(_Song instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'lyrics': instance.lyrics,
  'tags': instance.tags,
  'tagExplanations': instance.tagExplanations,
  'tagRecommendations': instance.tagRecommendations,
  'genre': instance.genre,
  'mood': instance.mood,
  'language': instance.language,
  'vocalStyle': instance.vocalStyle,
  'originalPrompt': instance.originalPrompt,
  'musicPrompt': instance.musicPrompt,
  'audioFilePath': instance.audioFilePath,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isFavorite': instance.isFavorite,
  'durationSeconds': instance.durationSeconds,
  'generationPromptId': instance.generationPromptId,
  'workflowName': instance.workflowName,
  'sourceType': _$SongSourceTypeEnumMap[instance.sourceType]!,
  'originalFileName': instance.originalFileName,
};

const _$SongSourceTypeEnumMap = {
  SongSourceType.generated: 'generated',
  SongSourceType.imported: 'imported',
};

_Playlist _$PlaylistFromJson(Map<String, dynamic> json) => _Playlist(
  id: json['id'] as String,
  name: json['name'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$PlaylistToJson(_Playlist instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

_SongGenerationRequest _$SongGenerationRequestFromJson(
  Map<String, dynamic> json,
) => _SongGenerationRequest(
  prompt: json['prompt'] as String,
  genres:
      (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  moods:
      (json['moods'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  language: json['language'] as String? ?? '',
  vocalStyle: json['vocalStyle'] as String? ?? '',
  durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 180,
  currentTitle: json['currentTitle'] as String?,
  currentLyrics: json['currentLyrics'] as String?,
  currentTags:
      (json['currentTags'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  operation:
      $enumDecodeNullable(_$GenerationOperationEnumMap, json['operation']) ??
      GenerationOperation.generate,
);

Map<String, dynamic> _$SongGenerationRequestToJson(
  _SongGenerationRequest instance,
) => <String, dynamic>{
  'prompt': instance.prompt,
  'genres': instance.genres,
  'moods': instance.moods,
  'language': instance.language,
  'vocalStyle': instance.vocalStyle,
  'durationSeconds': instance.durationSeconds,
  'currentTitle': instance.currentTitle,
  'currentLyrics': instance.currentLyrics,
  'currentTags': instance.currentTags,
  'operation': _$GenerationOperationEnumMap[instance.operation]!,
};

const _$GenerationOperationEnumMap = {
  GenerationOperation.generate: 'generate',
  GenerationOperation.regenerateLyrics: 'regenerateLyrics',
  GenerationOperation.improveLyrics: 'improveLyrics',
  GenerationOperation.improveTags: 'improveTags',
};

_SongGenerationResult _$SongGenerationResultFromJson(
  Map<String, dynamic> json,
) => _SongGenerationResult(
  title: json['title'] as String,
  lyrics: json['lyrics'] as String,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  tagExplanations:
      (json['tag_explanations'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  tagRecommendations:
      (json['tag_recommendations'] as List<dynamic>?)
          ?.map((e) => TagRecommendation.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TagRecommendation>[],
  musicPrompt: json['music_prompt'] as String,
  genre: json['genre'] as String? ?? '',
  mood: json['mood'] as String? ?? '',
  language: json['language'] as String? ?? '',
  vocalStyle: json['vocal_style'] as String? ?? '',
  durationSeconds: (json['duration_seconds'] as num?)?.toInt() ?? 180,
);

Map<String, dynamic> _$SongGenerationResultToJson(
  _SongGenerationResult instance,
) => <String, dynamic>{
  'title': instance.title,
  'lyrics': instance.lyrics,
  'tags': instance.tags,
  'tag_explanations': instance.tagExplanations,
  'tag_recommendations': instance.tagRecommendations,
  'music_prompt': instance.musicPrompt,
  'genre': instance.genre,
  'mood': instance.mood,
  'language': instance.language,
  'vocal_style': instance.vocalStyle,
  'duration_seconds': instance.durationSeconds,
};

_LyricsGenerationResult _$LyricsGenerationResultFromJson(
  Map<String, dynamic> json,
) => _LyricsGenerationResult(
  title: json['title'] as String,
  lyrics: json['lyrics'] as String,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$LyricsGenerationResultToJson(
  _LyricsGenerationResult instance,
) => <String, dynamic>{
  'title': instance.title,
  'lyrics': instance.lyrics,
  'tags': instance.tags,
};

_WorkflowBinding _$WorkflowBindingFromJson(Map<String, dynamic> json) =>
    _WorkflowBinding(
      nodeId: json['nodeId'] as String,
      inputKey: json['inputKey'] as String,
    );

Map<String, dynamic> _$WorkflowBindingToJson(_WorkflowBinding instance) =>
    <String, dynamic>{'nodeId': instance.nodeId, 'inputKey': instance.inputKey};

_ComfyUIWorkflow _$ComfyUIWorkflowFromJson(Map<String, dynamic> json) =>
    _ComfyUIWorkflow(
      name: json['name'] as String,
      graph: json['graph'] as Map<String, dynamic>,
      bindings:
          (json['bindings'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              WorkflowBinding.fromJson(e as Map<String, dynamic>),
            ),
          ) ??
          const <String, WorkflowBinding>{},
      outputNodeId: json['outputNodeId'] as String?,
    );

Map<String, dynamic> _$ComfyUIWorkflowToJson(_ComfyUIWorkflow instance) =>
    <String, dynamic>{
      'name': instance.name,
      'graph': instance.graph,
      'bindings': instance.bindings,
      'outputNodeId': instance.outputNodeId,
    };

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  lmStudioUrl: json['lmStudioUrl'] as String? ?? '',
  lmStudioModel: json['lmStudioModel'] as String? ?? 'gemma-4-12b-qat',
  comfyUiUrl: json['comfyUiUrl'] as String? ?? '',
  workflowName: json['workflowName'] as String? ?? 'Ace-Step 1.5 Turbo',
  workflowJson: json['workflowJson'] as String? ?? '',
  titleNodeId: json['titleNodeId'] as String? ?? '',
  titleInputKey: json['titleInputKey'] as String? ?? 'filename_prefix',
  lyricsNodeId: json['lyricsNodeId'] as String? ?? '',
  lyricsInputKey: json['lyricsInputKey'] as String? ?? 'lyrics',
  tagsNodeId: json['tagsNodeId'] as String? ?? '',
  tagsInputKey: json['tagsInputKey'] as String? ?? 'tags',
  promptNodeId: json['promptNodeId'] as String? ?? '',
  promptInputKey: json['promptInputKey'] as String? ?? 'text',
  durationNodeId: json['durationNodeId'] as String? ?? '',
  durationInputKey: json['durationInputKey'] as String? ?? 'duration',
  secondaryDurationNodeId: json['secondaryDurationNodeId'] as String? ?? '',
  secondaryDurationInputKey:
      json['secondaryDurationInputKey'] as String? ?? 'seconds',
  outputNodeId: json['outputNodeId'] as String? ?? '',
  themeMode:
      $enumDecodeNullable(_$AppThemeModeEnumMap, json['themeMode']) ??
      AppThemeMode.dark,
  defaultLanguage: json['defaultLanguage'] as String? ?? 'Tagalog-English',
  defaultGenre: json['defaultGenre'] as String? ?? 'Modern R&B',
  defaultDuration: (json['defaultDuration'] as num?)?.toInt() ?? 180,
  enableVoiceInput: json['enableVoiceInput'] as bool? ?? true,
  autoSaveGenerations: json['autoSaveGenerations'] as bool? ?? true,
  autoplayEnabled: json['autoplayEnabled'] as bool? ?? true,
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'lmStudioUrl': instance.lmStudioUrl,
      'lmStudioModel': instance.lmStudioModel,
      'comfyUiUrl': instance.comfyUiUrl,
      'workflowName': instance.workflowName,
      'workflowJson': instance.workflowJson,
      'titleNodeId': instance.titleNodeId,
      'titleInputKey': instance.titleInputKey,
      'lyricsNodeId': instance.lyricsNodeId,
      'lyricsInputKey': instance.lyricsInputKey,
      'tagsNodeId': instance.tagsNodeId,
      'tagsInputKey': instance.tagsInputKey,
      'promptNodeId': instance.promptNodeId,
      'promptInputKey': instance.promptInputKey,
      'durationNodeId': instance.durationNodeId,
      'durationInputKey': instance.durationInputKey,
      'secondaryDurationNodeId': instance.secondaryDurationNodeId,
      'secondaryDurationInputKey': instance.secondaryDurationInputKey,
      'outputNodeId': instance.outputNodeId,
      'themeMode': _$AppThemeModeEnumMap[instance.themeMode]!,
      'defaultLanguage': instance.defaultLanguage,
      'defaultGenre': instance.defaultGenre,
      'defaultDuration': instance.defaultDuration,
      'enableVoiceInput': instance.enableVoiceInput,
      'autoSaveGenerations': instance.autoSaveGenerations,
      'autoplayEnabled': instance.autoplayEnabled,
    };

const _$AppThemeModeEnumMap = {
  AppThemeMode.system: 'system',
  AppThemeMode.dark: 'dark',
  AppThemeMode.light: 'light',
};
