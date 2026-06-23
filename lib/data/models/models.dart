import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';
part 'models.g.dart';

enum GenerationOperation {
  generate,
  regenerateLyrics,
  improveLyrics,
  improveTags,
}

enum GenerationStepKind {
  promptCaptured,
  lyricsGenerated,
  tagsGenerated,
  musicRendering,
  trackReady,
}

enum GenerationStepStatus { pending, processing, complete, error }

enum AppThemeMode { system, dark, light }

enum SongSourceType { generated, imported }

enum ApiConnectionKind {
  idle,
  testing,
  connected,
  invalid,
  unreachable,
  timedOut,
  incompatible,
  serverError,
}

@freezed
abstract class TagRecommendation with _$TagRecommendation {
  const factory TagRecommendation({
    required String description,
    @Default(<String>[]) List<String> tags,
  }) = _TagRecommendation;

  factory TagRecommendation.fromJson(Map<String, dynamic> json) =>
      _$TagRecommendationFromJson(json);
}

@freezed
abstract class Song with _$Song {
  const factory Song({
    required String id,
    required String title,
    required String lyrics,
    @Default(<String>[]) List<String> tags,
    @Default(<String, String>{}) Map<String, String> tagExplanations,
    @Default(<TagRecommendation>[]) List<TagRecommendation> tagRecommendations,
    @Default('') String genre,
    @Default('') String mood,
    @Default('') String language,
    @Default('') String vocalStyle,
    @Default('') String originalPrompt,
    @Default('') String musicPrompt,
    required String audioFilePath,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(false) bool isFavorite,
    @Default(180) int durationSeconds,
    String? generationPromptId,
    String? workflowName,
    @Default(SongSourceType.generated) SongSourceType sourceType,
    String? originalFileName,
  }) = _Song;

  factory Song.fromJson(Map<String, dynamic> json) => _$SongFromJson(json);
}

@freezed
abstract class Playlist with _$Playlist {
  const factory Playlist({
    required String id,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Playlist;

  factory Playlist.fromJson(Map<String, dynamic> json) =>
      _$PlaylistFromJson(json);
}

@freezed
abstract class SongGenerationRequest with _$SongGenerationRequest {
  const factory SongGenerationRequest({
    required String prompt,
    @Default(<String>[]) List<String> genres,
    @Default(<String>[]) List<String> moods,
    @Default('') String language,
    @Default('') String vocalStyle,
    @Default(180) int durationSeconds,
    String? currentTitle,
    String? currentLyrics,
    @Default(<String>[]) List<String> currentTags,
    @Default(GenerationOperation.generate) GenerationOperation operation,
  }) = _SongGenerationRequest;

  factory SongGenerationRequest.fromJson(Map<String, dynamic> json) =>
      _$SongGenerationRequestFromJson(json);
}

@freezed
abstract class SongGenerationResult with _$SongGenerationResult {
  const factory SongGenerationResult({
    required String title,
    required String lyrics,
    @Default(<String>[]) List<String> tags,
    @JsonKey(name: 'tag_explanations')
    @Default(<String, String>{})
    Map<String, String> tagExplanations,
    @JsonKey(name: 'tag_recommendations')
    @Default(<TagRecommendation>[])
    List<TagRecommendation> tagRecommendations,
    @JsonKey(name: 'music_prompt') required String musicPrompt,
    @Default('') String genre,
    @Default('') String mood,
    @Default('') String language,
    @JsonKey(name: 'vocal_style') @Default('') String vocalStyle,
    @JsonKey(name: 'duration_seconds') @Default(180) int durationSeconds,
  }) = _SongGenerationResult;

  factory SongGenerationResult.fromJson(Map<String, dynamic> json) =>
      _$SongGenerationResultFromJson(json);
}

@freezed
abstract class LyricsGenerationResult with _$LyricsGenerationResult {
  const factory LyricsGenerationResult({
    required String title,
    required String lyrics,
    @Default(<String>[]) List<String> tags,
  }) = _LyricsGenerationResult;

  factory LyricsGenerationResult.fromJson(Map<String, dynamic> json) =>
      _$LyricsGenerationResultFromJson(json);
}

@freezed
abstract class WorkflowBinding with _$WorkflowBinding {
  const factory WorkflowBinding({
    required String nodeId,
    required String inputKey,
  }) = _WorkflowBinding;

  factory WorkflowBinding.fromJson(Map<String, dynamic> json) =>
      _$WorkflowBindingFromJson(json);
}

@freezed
abstract class ComfyUIWorkflow with _$ComfyUIWorkflow {
  const factory ComfyUIWorkflow({
    required String name,
    required Map<String, dynamic> graph,
    @Default(<String, WorkflowBinding>{}) Map<String, WorkflowBinding> bindings,
    String? outputNodeId,
  }) = _ComfyUIWorkflow;

  factory ComfyUIWorkflow.fromJson(Map<String, dynamic> json) =>
      _$ComfyUIWorkflowFromJson(json);
}

@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default('') String lmStudioUrl,
    @Default('gemma-4-12b-qat') String lmStudioModel,
    @Default('') String comfyUiUrl,
    @Default('Ace-Step 1.5 Turbo') String workflowName,
    @Default('') String workflowJson,
    @Default('') String titleNodeId,
    @Default('filename_prefix') String titleInputKey,
    @Default('') String lyricsNodeId,
    @Default('lyrics') String lyricsInputKey,
    @Default('') String tagsNodeId,
    @Default('tags') String tagsInputKey,
    @Default('') String promptNodeId,
    @Default('text') String promptInputKey,
    @Default('') String durationNodeId,
    @Default('duration') String durationInputKey,
    @Default('') String secondaryDurationNodeId,
    @Default('seconds') String secondaryDurationInputKey,
    @Default('') String outputNodeId,
    @Default(AppThemeMode.dark) AppThemeMode themeMode,
    @Default('Tagalog-English') String defaultLanguage,
    @Default('Modern R&B') String defaultGenre,
    @Default(180) int defaultDuration,
    @Default(true) bool enableVoiceInput,
    @Default(true) bool autoSaveGenerations,
    @Default(true) bool autoplayEnabled,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}

@freezed
abstract class GenerationStep with _$GenerationStep {
  const factory GenerationStep({
    required GenerationStepKind kind,
    @Default(GenerationStepStatus.pending) GenerationStepStatus status,
    String? message,
  }) = _GenerationStep;
}

@freezed
abstract class ApiConnectionStatus with _$ApiConnectionStatus {
  const factory ApiConnectionStatus({
    @Default(ApiConnectionKind.idle) ApiConnectionKind kind,
    String? message,
    int? latencyMs,
  }) = _ApiConnectionStatus;
}
