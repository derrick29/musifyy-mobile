// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SongRecordsTable extends SongRecords
    with TableInfo<$SongRecordsTable, SongRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SongRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lyricsMeta = const VerificationMeta('lyrics');
  @override
  late final GeneratedColumn<String> lyrics = GeneratedColumn<String>(
    'lyrics',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _tagExplanationsJsonMeta =
      const VerificationMeta('tagExplanationsJson');
  @override
  late final GeneratedColumn<String> tagExplanationsJson =
      GeneratedColumn<String>(
        'tag_explanations_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _tagRecommendationsJsonMeta =
      const VerificationMeta('tagRecommendationsJson');
  @override
  late final GeneratedColumn<String> tagRecommendationsJson =
      GeneratedColumn<String>(
        'tag_recommendations_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _genreMeta = const VerificationMeta('genre');
  @override
  late final GeneratedColumn<String> genre = GeneratedColumn<String>(
    'genre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<String> mood = GeneratedColumn<String>(
    'mood',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _vocalStyleMeta = const VerificationMeta(
    'vocalStyle',
  );
  @override
  late final GeneratedColumn<String> vocalStyle = GeneratedColumn<String>(
    'vocal_style',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _originalPromptMeta = const VerificationMeta(
    'originalPrompt',
  );
  @override
  late final GeneratedColumn<String> originalPrompt = GeneratedColumn<String>(
    'original_prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _musicPromptMeta = const VerificationMeta(
    'musicPrompt',
  );
  @override
  late final GeneratedColumn<String> musicPrompt = GeneratedColumn<String>(
    'music_prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _audioFilePathMeta = const VerificationMeta(
    'audioFilePath',
  );
  @override
  late final GeneratedColumn<String> audioFilePath = GeneratedColumn<String>(
    'audio_file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(180),
  );
  static const VerificationMeta _generationPromptIdMeta =
      const VerificationMeta('generationPromptId');
  @override
  late final GeneratedColumn<String> generationPromptId =
      GeneratedColumn<String>(
        'generation_prompt_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _workflowNameMeta = const VerificationMeta(
    'workflowName',
  );
  @override
  late final GeneratedColumn<String> workflowName = GeneratedColumn<String>(
    'workflow_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('generated'),
  );
  static const VerificationMeta _originalFileNameMeta = const VerificationMeta(
    'originalFileName',
  );
  @override
  late final GeneratedColumn<String> originalFileName = GeneratedColumn<String>(
    'original_file_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    lyrics,
    tagsJson,
    tagExplanationsJson,
    tagRecommendationsJson,
    genre,
    mood,
    language,
    vocalStyle,
    originalPrompt,
    musicPrompt,
    audioFilePath,
    createdAt,
    updatedAt,
    isFavorite,
    durationSeconds,
    generationPromptId,
    workflowName,
    sourceType,
    originalFileName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'song_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<SongRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('lyrics')) {
      context.handle(
        _lyricsMeta,
        lyrics.isAcceptableOrUnknown(data['lyrics']!, _lyricsMeta),
      );
    } else if (isInserting) {
      context.missing(_lyricsMeta);
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('tag_explanations_json')) {
      context.handle(
        _tagExplanationsJsonMeta,
        tagExplanationsJson.isAcceptableOrUnknown(
          data['tag_explanations_json']!,
          _tagExplanationsJsonMeta,
        ),
      );
    }
    if (data.containsKey('tag_recommendations_json')) {
      context.handle(
        _tagRecommendationsJsonMeta,
        tagRecommendationsJson.isAcceptableOrUnknown(
          data['tag_recommendations_json']!,
          _tagRecommendationsJsonMeta,
        ),
      );
    }
    if (data.containsKey('genre')) {
      context.handle(
        _genreMeta,
        genre.isAcceptableOrUnknown(data['genre']!, _genreMeta),
      );
    }
    if (data.containsKey('mood')) {
      context.handle(
        _moodMeta,
        mood.isAcceptableOrUnknown(data['mood']!, _moodMeta),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('vocal_style')) {
      context.handle(
        _vocalStyleMeta,
        vocalStyle.isAcceptableOrUnknown(data['vocal_style']!, _vocalStyleMeta),
      );
    }
    if (data.containsKey('original_prompt')) {
      context.handle(
        _originalPromptMeta,
        originalPrompt.isAcceptableOrUnknown(
          data['original_prompt']!,
          _originalPromptMeta,
        ),
      );
    }
    if (data.containsKey('music_prompt')) {
      context.handle(
        _musicPromptMeta,
        musicPrompt.isAcceptableOrUnknown(
          data['music_prompt']!,
          _musicPromptMeta,
        ),
      );
    }
    if (data.containsKey('audio_file_path')) {
      context.handle(
        _audioFilePathMeta,
        audioFilePath.isAcceptableOrUnknown(
          data['audio_file_path']!,
          _audioFilePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_audioFilePathMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('generation_prompt_id')) {
      context.handle(
        _generationPromptIdMeta,
        generationPromptId.isAcceptableOrUnknown(
          data['generation_prompt_id']!,
          _generationPromptIdMeta,
        ),
      );
    }
    if (data.containsKey('workflow_name')) {
      context.handle(
        _workflowNameMeta,
        workflowName.isAcceptableOrUnknown(
          data['workflow_name']!,
          _workflowNameMeta,
        ),
      );
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    }
    if (data.containsKey('original_file_name')) {
      context.handle(
        _originalFileNameMeta,
        originalFileName.isAcceptableOrUnknown(
          data['original_file_name']!,
          _originalFileNameMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SongRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SongRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      lyrics: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lyrics'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      tagExplanationsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag_explanations_json'],
      )!,
      tagRecommendationsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag_recommendations_json'],
      )!,
      genre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genre'],
      )!,
      mood: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mood'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      vocalStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vocal_style'],
      )!,
      originalPrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_prompt'],
      )!,
      musicPrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}music_prompt'],
      )!,
      audioFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_file_path'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      generationPromptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generation_prompt_id'],
      ),
      workflowName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workflow_name'],
      ),
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      originalFileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_file_name'],
      ),
    );
  }

  @override
  $SongRecordsTable createAlias(String alias) {
    return $SongRecordsTable(attachedDatabase, alias);
  }
}

class SongRecord extends DataClass implements Insertable<SongRecord> {
  final String id;
  final String title;
  final String lyrics;
  final String tagsJson;
  final String tagExplanationsJson;
  final String tagRecommendationsJson;
  final String genre;
  final String mood;
  final String language;
  final String vocalStyle;
  final String originalPrompt;
  final String musicPrompt;
  final String audioFilePath;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isFavorite;
  final int durationSeconds;
  final String? generationPromptId;
  final String? workflowName;
  final String sourceType;
  final String? originalFileName;
  const SongRecord({
    required this.id,
    required this.title,
    required this.lyrics,
    required this.tagsJson,
    required this.tagExplanationsJson,
    required this.tagRecommendationsJson,
    required this.genre,
    required this.mood,
    required this.language,
    required this.vocalStyle,
    required this.originalPrompt,
    required this.musicPrompt,
    required this.audioFilePath,
    required this.createdAt,
    required this.updatedAt,
    required this.isFavorite,
    required this.durationSeconds,
    this.generationPromptId,
    this.workflowName,
    required this.sourceType,
    this.originalFileName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['lyrics'] = Variable<String>(lyrics);
    map['tags_json'] = Variable<String>(tagsJson);
    map['tag_explanations_json'] = Variable<String>(tagExplanationsJson);
    map['tag_recommendations_json'] = Variable<String>(tagRecommendationsJson);
    map['genre'] = Variable<String>(genre);
    map['mood'] = Variable<String>(mood);
    map['language'] = Variable<String>(language);
    map['vocal_style'] = Variable<String>(vocalStyle);
    map['original_prompt'] = Variable<String>(originalPrompt);
    map['music_prompt'] = Variable<String>(musicPrompt);
    map['audio_file_path'] = Variable<String>(audioFilePath);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    if (!nullToAbsent || generationPromptId != null) {
      map['generation_prompt_id'] = Variable<String>(generationPromptId);
    }
    if (!nullToAbsent || workflowName != null) {
      map['workflow_name'] = Variable<String>(workflowName);
    }
    map['source_type'] = Variable<String>(sourceType);
    if (!nullToAbsent || originalFileName != null) {
      map['original_file_name'] = Variable<String>(originalFileName);
    }
    return map;
  }

  SongRecordsCompanion toCompanion(bool nullToAbsent) {
    return SongRecordsCompanion(
      id: Value(id),
      title: Value(title),
      lyrics: Value(lyrics),
      tagsJson: Value(tagsJson),
      tagExplanationsJson: Value(tagExplanationsJson),
      tagRecommendationsJson: Value(tagRecommendationsJson),
      genre: Value(genre),
      mood: Value(mood),
      language: Value(language),
      vocalStyle: Value(vocalStyle),
      originalPrompt: Value(originalPrompt),
      musicPrompt: Value(musicPrompt),
      audioFilePath: Value(audioFilePath),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isFavorite: Value(isFavorite),
      durationSeconds: Value(durationSeconds),
      generationPromptId: generationPromptId == null && nullToAbsent
          ? const Value.absent()
          : Value(generationPromptId),
      workflowName: workflowName == null && nullToAbsent
          ? const Value.absent()
          : Value(workflowName),
      sourceType: Value(sourceType),
      originalFileName: originalFileName == null && nullToAbsent
          ? const Value.absent()
          : Value(originalFileName),
    );
  }

  factory SongRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SongRecord(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      lyrics: serializer.fromJson<String>(json['lyrics']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      tagExplanationsJson: serializer.fromJson<String>(
        json['tagExplanationsJson'],
      ),
      tagRecommendationsJson: serializer.fromJson<String>(
        json['tagRecommendationsJson'],
      ),
      genre: serializer.fromJson<String>(json['genre']),
      mood: serializer.fromJson<String>(json['mood']),
      language: serializer.fromJson<String>(json['language']),
      vocalStyle: serializer.fromJson<String>(json['vocalStyle']),
      originalPrompt: serializer.fromJson<String>(json['originalPrompt']),
      musicPrompt: serializer.fromJson<String>(json['musicPrompt']),
      audioFilePath: serializer.fromJson<String>(json['audioFilePath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      generationPromptId: serializer.fromJson<String?>(
        json['generationPromptId'],
      ),
      workflowName: serializer.fromJson<String?>(json['workflowName']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      originalFileName: serializer.fromJson<String?>(json['originalFileName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'lyrics': serializer.toJson<String>(lyrics),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'tagExplanationsJson': serializer.toJson<String>(tagExplanationsJson),
      'tagRecommendationsJson': serializer.toJson<String>(
        tagRecommendationsJson,
      ),
      'genre': serializer.toJson<String>(genre),
      'mood': serializer.toJson<String>(mood),
      'language': serializer.toJson<String>(language),
      'vocalStyle': serializer.toJson<String>(vocalStyle),
      'originalPrompt': serializer.toJson<String>(originalPrompt),
      'musicPrompt': serializer.toJson<String>(musicPrompt),
      'audioFilePath': serializer.toJson<String>(audioFilePath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'generationPromptId': serializer.toJson<String?>(generationPromptId),
      'workflowName': serializer.toJson<String?>(workflowName),
      'sourceType': serializer.toJson<String>(sourceType),
      'originalFileName': serializer.toJson<String?>(originalFileName),
    };
  }

  SongRecord copyWith({
    String? id,
    String? title,
    String? lyrics,
    String? tagsJson,
    String? tagExplanationsJson,
    String? tagRecommendationsJson,
    String? genre,
    String? mood,
    String? language,
    String? vocalStyle,
    String? originalPrompt,
    String? musicPrompt,
    String? audioFilePath,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isFavorite,
    int? durationSeconds,
    Value<String?> generationPromptId = const Value.absent(),
    Value<String?> workflowName = const Value.absent(),
    String? sourceType,
    Value<String?> originalFileName = const Value.absent(),
  }) => SongRecord(
    id: id ?? this.id,
    title: title ?? this.title,
    lyrics: lyrics ?? this.lyrics,
    tagsJson: tagsJson ?? this.tagsJson,
    tagExplanationsJson: tagExplanationsJson ?? this.tagExplanationsJson,
    tagRecommendationsJson:
        tagRecommendationsJson ?? this.tagRecommendationsJson,
    genre: genre ?? this.genre,
    mood: mood ?? this.mood,
    language: language ?? this.language,
    vocalStyle: vocalStyle ?? this.vocalStyle,
    originalPrompt: originalPrompt ?? this.originalPrompt,
    musicPrompt: musicPrompt ?? this.musicPrompt,
    audioFilePath: audioFilePath ?? this.audioFilePath,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isFavorite: isFavorite ?? this.isFavorite,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    generationPromptId: generationPromptId.present
        ? generationPromptId.value
        : this.generationPromptId,
    workflowName: workflowName.present ? workflowName.value : this.workflowName,
    sourceType: sourceType ?? this.sourceType,
    originalFileName: originalFileName.present
        ? originalFileName.value
        : this.originalFileName,
  );
  SongRecord copyWithCompanion(SongRecordsCompanion data) {
    return SongRecord(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      lyrics: data.lyrics.present ? data.lyrics.value : this.lyrics,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      tagExplanationsJson: data.tagExplanationsJson.present
          ? data.tagExplanationsJson.value
          : this.tagExplanationsJson,
      tagRecommendationsJson: data.tagRecommendationsJson.present
          ? data.tagRecommendationsJson.value
          : this.tagRecommendationsJson,
      genre: data.genre.present ? data.genre.value : this.genre,
      mood: data.mood.present ? data.mood.value : this.mood,
      language: data.language.present ? data.language.value : this.language,
      vocalStyle: data.vocalStyle.present
          ? data.vocalStyle.value
          : this.vocalStyle,
      originalPrompt: data.originalPrompt.present
          ? data.originalPrompt.value
          : this.originalPrompt,
      musicPrompt: data.musicPrompt.present
          ? data.musicPrompt.value
          : this.musicPrompt,
      audioFilePath: data.audioFilePath.present
          ? data.audioFilePath.value
          : this.audioFilePath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      generationPromptId: data.generationPromptId.present
          ? data.generationPromptId.value
          : this.generationPromptId,
      workflowName: data.workflowName.present
          ? data.workflowName.value
          : this.workflowName,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      originalFileName: data.originalFileName.present
          ? data.originalFileName.value
          : this.originalFileName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SongRecord(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('lyrics: $lyrics, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('tagExplanationsJson: $tagExplanationsJson, ')
          ..write('tagRecommendationsJson: $tagRecommendationsJson, ')
          ..write('genre: $genre, ')
          ..write('mood: $mood, ')
          ..write('language: $language, ')
          ..write('vocalStyle: $vocalStyle, ')
          ..write('originalPrompt: $originalPrompt, ')
          ..write('musicPrompt: $musicPrompt, ')
          ..write('audioFilePath: $audioFilePath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('generationPromptId: $generationPromptId, ')
          ..write('workflowName: $workflowName, ')
          ..write('sourceType: $sourceType, ')
          ..write('originalFileName: $originalFileName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    title,
    lyrics,
    tagsJson,
    tagExplanationsJson,
    tagRecommendationsJson,
    genre,
    mood,
    language,
    vocalStyle,
    originalPrompt,
    musicPrompt,
    audioFilePath,
    createdAt,
    updatedAt,
    isFavorite,
    durationSeconds,
    generationPromptId,
    workflowName,
    sourceType,
    originalFileName,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SongRecord &&
          other.id == this.id &&
          other.title == this.title &&
          other.lyrics == this.lyrics &&
          other.tagsJson == this.tagsJson &&
          other.tagExplanationsJson == this.tagExplanationsJson &&
          other.tagRecommendationsJson == this.tagRecommendationsJson &&
          other.genre == this.genre &&
          other.mood == this.mood &&
          other.language == this.language &&
          other.vocalStyle == this.vocalStyle &&
          other.originalPrompt == this.originalPrompt &&
          other.musicPrompt == this.musicPrompt &&
          other.audioFilePath == this.audioFilePath &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isFavorite == this.isFavorite &&
          other.durationSeconds == this.durationSeconds &&
          other.generationPromptId == this.generationPromptId &&
          other.workflowName == this.workflowName &&
          other.sourceType == this.sourceType &&
          other.originalFileName == this.originalFileName);
}

class SongRecordsCompanion extends UpdateCompanion<SongRecord> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> lyrics;
  final Value<String> tagsJson;
  final Value<String> tagExplanationsJson;
  final Value<String> tagRecommendationsJson;
  final Value<String> genre;
  final Value<String> mood;
  final Value<String> language;
  final Value<String> vocalStyle;
  final Value<String> originalPrompt;
  final Value<String> musicPrompt;
  final Value<String> audioFilePath;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isFavorite;
  final Value<int> durationSeconds;
  final Value<String?> generationPromptId;
  final Value<String?> workflowName;
  final Value<String> sourceType;
  final Value<String?> originalFileName;
  final Value<int> rowid;
  const SongRecordsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.lyrics = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.tagExplanationsJson = const Value.absent(),
    this.tagRecommendationsJson = const Value.absent(),
    this.genre = const Value.absent(),
    this.mood = const Value.absent(),
    this.language = const Value.absent(),
    this.vocalStyle = const Value.absent(),
    this.originalPrompt = const Value.absent(),
    this.musicPrompt = const Value.absent(),
    this.audioFilePath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.generationPromptId = const Value.absent(),
    this.workflowName = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.originalFileName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SongRecordsCompanion.insert({
    required String id,
    required String title,
    required String lyrics,
    this.tagsJson = const Value.absent(),
    this.tagExplanationsJson = const Value.absent(),
    this.tagRecommendationsJson = const Value.absent(),
    this.genre = const Value.absent(),
    this.mood = const Value.absent(),
    this.language = const Value.absent(),
    this.vocalStyle = const Value.absent(),
    this.originalPrompt = const Value.absent(),
    this.musicPrompt = const Value.absent(),
    required String audioFilePath,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isFavorite = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.generationPromptId = const Value.absent(),
    this.workflowName = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.originalFileName = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       lyrics = Value(lyrics),
       audioFilePath = Value(audioFilePath),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SongRecord> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? lyrics,
    Expression<String>? tagsJson,
    Expression<String>? tagExplanationsJson,
    Expression<String>? tagRecommendationsJson,
    Expression<String>? genre,
    Expression<String>? mood,
    Expression<String>? language,
    Expression<String>? vocalStyle,
    Expression<String>? originalPrompt,
    Expression<String>? musicPrompt,
    Expression<String>? audioFilePath,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isFavorite,
    Expression<int>? durationSeconds,
    Expression<String>? generationPromptId,
    Expression<String>? workflowName,
    Expression<String>? sourceType,
    Expression<String>? originalFileName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (lyrics != null) 'lyrics': lyrics,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (tagExplanationsJson != null)
        'tag_explanations_json': tagExplanationsJson,
      if (tagRecommendationsJson != null)
        'tag_recommendations_json': tagRecommendationsJson,
      if (genre != null) 'genre': genre,
      if (mood != null) 'mood': mood,
      if (language != null) 'language': language,
      if (vocalStyle != null) 'vocal_style': vocalStyle,
      if (originalPrompt != null) 'original_prompt': originalPrompt,
      if (musicPrompt != null) 'music_prompt': musicPrompt,
      if (audioFilePath != null) 'audio_file_path': audioFilePath,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (generationPromptId != null)
        'generation_prompt_id': generationPromptId,
      if (workflowName != null) 'workflow_name': workflowName,
      if (sourceType != null) 'source_type': sourceType,
      if (originalFileName != null) 'original_file_name': originalFileName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SongRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? lyrics,
    Value<String>? tagsJson,
    Value<String>? tagExplanationsJson,
    Value<String>? tagRecommendationsJson,
    Value<String>? genre,
    Value<String>? mood,
    Value<String>? language,
    Value<String>? vocalStyle,
    Value<String>? originalPrompt,
    Value<String>? musicPrompt,
    Value<String>? audioFilePath,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isFavorite,
    Value<int>? durationSeconds,
    Value<String?>? generationPromptId,
    Value<String?>? workflowName,
    Value<String>? sourceType,
    Value<String?>? originalFileName,
    Value<int>? rowid,
  }) {
    return SongRecordsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      lyrics: lyrics ?? this.lyrics,
      tagsJson: tagsJson ?? this.tagsJson,
      tagExplanationsJson: tagExplanationsJson ?? this.tagExplanationsJson,
      tagRecommendationsJson:
          tagRecommendationsJson ?? this.tagRecommendationsJson,
      genre: genre ?? this.genre,
      mood: mood ?? this.mood,
      language: language ?? this.language,
      vocalStyle: vocalStyle ?? this.vocalStyle,
      originalPrompt: originalPrompt ?? this.originalPrompt,
      musicPrompt: musicPrompt ?? this.musicPrompt,
      audioFilePath: audioFilePath ?? this.audioFilePath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isFavorite: isFavorite ?? this.isFavorite,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      generationPromptId: generationPromptId ?? this.generationPromptId,
      workflowName: workflowName ?? this.workflowName,
      sourceType: sourceType ?? this.sourceType,
      originalFileName: originalFileName ?? this.originalFileName,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (lyrics.present) {
      map['lyrics'] = Variable<String>(lyrics.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (tagExplanationsJson.present) {
      map['tag_explanations_json'] = Variable<String>(
        tagExplanationsJson.value,
      );
    }
    if (tagRecommendationsJson.present) {
      map['tag_recommendations_json'] = Variable<String>(
        tagRecommendationsJson.value,
      );
    }
    if (genre.present) {
      map['genre'] = Variable<String>(genre.value);
    }
    if (mood.present) {
      map['mood'] = Variable<String>(mood.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (vocalStyle.present) {
      map['vocal_style'] = Variable<String>(vocalStyle.value);
    }
    if (originalPrompt.present) {
      map['original_prompt'] = Variable<String>(originalPrompt.value);
    }
    if (musicPrompt.present) {
      map['music_prompt'] = Variable<String>(musicPrompt.value);
    }
    if (audioFilePath.present) {
      map['audio_file_path'] = Variable<String>(audioFilePath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (generationPromptId.present) {
      map['generation_prompt_id'] = Variable<String>(generationPromptId.value);
    }
    if (workflowName.present) {
      map['workflow_name'] = Variable<String>(workflowName.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (originalFileName.present) {
      map['original_file_name'] = Variable<String>(originalFileName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SongRecordsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('lyrics: $lyrics, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('tagExplanationsJson: $tagExplanationsJson, ')
          ..write('tagRecommendationsJson: $tagRecommendationsJson, ')
          ..write('genre: $genre, ')
          ..write('mood: $mood, ')
          ..write('language: $language, ')
          ..write('vocalStyle: $vocalStyle, ')
          ..write('originalPrompt: $originalPrompt, ')
          ..write('musicPrompt: $musicPrompt, ')
          ..write('audioFilePath: $audioFilePath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('generationPromptId: $generationPromptId, ')
          ..write('workflowName: $workflowName, ')
          ..write('sourceType: $sourceType, ')
          ..write('originalFileName: $originalFileName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LyricsDraftRecordsTable extends LyricsDraftRecords
    with TableInfo<$LyricsDraftRecordsTable, LyricsDraftRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LyricsDraftRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promptMeta = const VerificationMeta('prompt');
  @override
  late final GeneratedColumn<String> prompt = GeneratedColumn<String>(
    'prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _toneMeta = const VerificationMeta('tone');
  @override
  late final GeneratedColumn<String> tone = GeneratedColumn<String>(
    'tone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Emotional'),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Untitled Draft'),
  );
  static const VerificationMeta _lyricsMeta = const VerificationMeta('lyrics');
  @override
  late final GeneratedColumn<String> lyrics = GeneratedColumn<String>(
    'lyrics',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    prompt,
    tone,
    title,
    lyrics,
    tagsJson,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lyrics_draft_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<LyricsDraftRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('prompt')) {
      context.handle(
        _promptMeta,
        prompt.isAcceptableOrUnknown(data['prompt']!, _promptMeta),
      );
    }
    if (data.containsKey('tone')) {
      context.handle(
        _toneMeta,
        tone.isAcceptableOrUnknown(data['tone']!, _toneMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('lyrics')) {
      context.handle(
        _lyricsMeta,
        lyrics.isAcceptableOrUnknown(data['lyrics']!, _lyricsMeta),
      );
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LyricsDraftRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LyricsDraftRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      prompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt'],
      )!,
      tone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tone'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      lyrics: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lyrics'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LyricsDraftRecordsTable createAlias(String alias) {
    return $LyricsDraftRecordsTable(attachedDatabase, alias);
  }
}

class LyricsDraftRecord extends DataClass
    implements Insertable<LyricsDraftRecord> {
  final String id;
  final String prompt;
  final String tone;
  final String title;
  final String lyrics;
  final String tagsJson;
  final DateTime updatedAt;
  const LyricsDraftRecord({
    required this.id,
    required this.prompt,
    required this.tone,
    required this.title,
    required this.lyrics,
    required this.tagsJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['prompt'] = Variable<String>(prompt);
    map['tone'] = Variable<String>(tone);
    map['title'] = Variable<String>(title);
    map['lyrics'] = Variable<String>(lyrics);
    map['tags_json'] = Variable<String>(tagsJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LyricsDraftRecordsCompanion toCompanion(bool nullToAbsent) {
    return LyricsDraftRecordsCompanion(
      id: Value(id),
      prompt: Value(prompt),
      tone: Value(tone),
      title: Value(title),
      lyrics: Value(lyrics),
      tagsJson: Value(tagsJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory LyricsDraftRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LyricsDraftRecord(
      id: serializer.fromJson<String>(json['id']),
      prompt: serializer.fromJson<String>(json['prompt']),
      tone: serializer.fromJson<String>(json['tone']),
      title: serializer.fromJson<String>(json['title']),
      lyrics: serializer.fromJson<String>(json['lyrics']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'prompt': serializer.toJson<String>(prompt),
      'tone': serializer.toJson<String>(tone),
      'title': serializer.toJson<String>(title),
      'lyrics': serializer.toJson<String>(lyrics),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LyricsDraftRecord copyWith({
    String? id,
    String? prompt,
    String? tone,
    String? title,
    String? lyrics,
    String? tagsJson,
    DateTime? updatedAt,
  }) => LyricsDraftRecord(
    id: id ?? this.id,
    prompt: prompt ?? this.prompt,
    tone: tone ?? this.tone,
    title: title ?? this.title,
    lyrics: lyrics ?? this.lyrics,
    tagsJson: tagsJson ?? this.tagsJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LyricsDraftRecord copyWithCompanion(LyricsDraftRecordsCompanion data) {
    return LyricsDraftRecord(
      id: data.id.present ? data.id.value : this.id,
      prompt: data.prompt.present ? data.prompt.value : this.prompt,
      tone: data.tone.present ? data.tone.value : this.tone,
      title: data.title.present ? data.title.value : this.title,
      lyrics: data.lyrics.present ? data.lyrics.value : this.lyrics,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LyricsDraftRecord(')
          ..write('id: $id, ')
          ..write('prompt: $prompt, ')
          ..write('tone: $tone, ')
          ..write('title: $title, ')
          ..write('lyrics: $lyrics, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, prompt, tone, title, lyrics, tagsJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LyricsDraftRecord &&
          other.id == this.id &&
          other.prompt == this.prompt &&
          other.tone == this.tone &&
          other.title == this.title &&
          other.lyrics == this.lyrics &&
          other.tagsJson == this.tagsJson &&
          other.updatedAt == this.updatedAt);
}

class LyricsDraftRecordsCompanion extends UpdateCompanion<LyricsDraftRecord> {
  final Value<String> id;
  final Value<String> prompt;
  final Value<String> tone;
  final Value<String> title;
  final Value<String> lyrics;
  final Value<String> tagsJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LyricsDraftRecordsCompanion({
    this.id = const Value.absent(),
    this.prompt = const Value.absent(),
    this.tone = const Value.absent(),
    this.title = const Value.absent(),
    this.lyrics = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LyricsDraftRecordsCompanion.insert({
    required String id,
    this.prompt = const Value.absent(),
    this.tone = const Value.absent(),
    this.title = const Value.absent(),
    this.lyrics = const Value.absent(),
    this.tagsJson = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<LyricsDraftRecord> custom({
    Expression<String>? id,
    Expression<String>? prompt,
    Expression<String>? tone,
    Expression<String>? title,
    Expression<String>? lyrics,
    Expression<String>? tagsJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prompt != null) 'prompt': prompt,
      if (tone != null) 'tone': tone,
      if (title != null) 'title': title,
      if (lyrics != null) 'lyrics': lyrics,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LyricsDraftRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? prompt,
    Value<String>? tone,
    Value<String>? title,
    Value<String>? lyrics,
    Value<String>? tagsJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LyricsDraftRecordsCompanion(
      id: id ?? this.id,
      prompt: prompt ?? this.prompt,
      tone: tone ?? this.tone,
      title: title ?? this.title,
      lyrics: lyrics ?? this.lyrics,
      tagsJson: tagsJson ?? this.tagsJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (prompt.present) {
      map['prompt'] = Variable<String>(prompt.value);
    }
    if (tone.present) {
      map['tone'] = Variable<String>(tone.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (lyrics.present) {
      map['lyrics'] = Variable<String>(lyrics.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LyricsDraftRecordsCompanion(')
          ..write('id: $id, ')
          ..write('prompt: $prompt, ')
          ..write('tone: $tone, ')
          ..write('title: $title, ')
          ..write('lyrics: $lyrics, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlaylistRecordsTable extends PlaylistRecords
    with TableInfo<$PlaylistRecordsTable, PlaylistRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlist_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaylistRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaylistRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PlaylistRecordsTable createAlias(String alias) {
    return $PlaylistRecordsTable(attachedDatabase, alias);
  }
}

class PlaylistRecord extends DataClass implements Insertable<PlaylistRecord> {
  final String id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PlaylistRecord({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PlaylistRecordsCompanion toCompanion(bool nullToAbsent) {
    return PlaylistRecordsCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PlaylistRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaylistRecord(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PlaylistRecord copyWith({
    String? id,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PlaylistRecord(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PlaylistRecord copyWithCompanion(PlaylistRecordsCompanion data) {
    return PlaylistRecord(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistRecord(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaylistRecord &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PlaylistRecordsCompanion extends UpdateCompanion<PlaylistRecord> {
  final Value<String> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PlaylistRecordsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlaylistRecordsCompanion.insert({
    required String id,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PlaylistRecord> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlaylistRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PlaylistRecordsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistRecordsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlaylistSongRecordsTable extends PlaylistSongRecords
    with TableInfo<$PlaylistSongRecordsTable, PlaylistSongRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistSongRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _playlistIdMeta = const VerificationMeta(
    'playlistId',
  );
  @override
  late final GeneratedColumn<String> playlistId = GeneratedColumn<String>(
    'playlist_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES playlist_records (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _songIdMeta = const VerificationMeta('songId');
  @override
  late final GeneratedColumn<String> songId = GeneratedColumn<String>(
    'song_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES song_records (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [playlistId, songId, position, addedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlist_song_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaylistSongRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('playlist_id')) {
      context.handle(
        _playlistIdMeta,
        playlistId.isAcceptableOrUnknown(data['playlist_id']!, _playlistIdMeta),
      );
    } else if (isInserting) {
      context.missing(_playlistIdMeta);
    }
    if (data.containsKey('song_id')) {
      context.handle(
        _songIdMeta,
        songId.isAcceptableOrUnknown(data['song_id']!, _songIdMeta),
      );
    } else if (isInserting) {
      context.missing(_songIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {playlistId, songId};
  @override
  PlaylistSongRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistSongRecord(
      playlistId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}playlist_id'],
      )!,
      songId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}song_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $PlaylistSongRecordsTable createAlias(String alias) {
    return $PlaylistSongRecordsTable(attachedDatabase, alias);
  }
}

class PlaylistSongRecord extends DataClass
    implements Insertable<PlaylistSongRecord> {
  final String playlistId;
  final String songId;
  final int position;
  final DateTime addedAt;
  const PlaylistSongRecord({
    required this.playlistId,
    required this.songId,
    required this.position,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['playlist_id'] = Variable<String>(playlistId);
    map['song_id'] = Variable<String>(songId);
    map['position'] = Variable<int>(position);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  PlaylistSongRecordsCompanion toCompanion(bool nullToAbsent) {
    return PlaylistSongRecordsCompanion(
      playlistId: Value(playlistId),
      songId: Value(songId),
      position: Value(position),
      addedAt: Value(addedAt),
    );
  }

  factory PlaylistSongRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaylistSongRecord(
      playlistId: serializer.fromJson<String>(json['playlistId']),
      songId: serializer.fromJson<String>(json['songId']),
      position: serializer.fromJson<int>(json['position']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'playlistId': serializer.toJson<String>(playlistId),
      'songId': serializer.toJson<String>(songId),
      'position': serializer.toJson<int>(position),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  PlaylistSongRecord copyWith({
    String? playlistId,
    String? songId,
    int? position,
    DateTime? addedAt,
  }) => PlaylistSongRecord(
    playlistId: playlistId ?? this.playlistId,
    songId: songId ?? this.songId,
    position: position ?? this.position,
    addedAt: addedAt ?? this.addedAt,
  );
  PlaylistSongRecord copyWithCompanion(PlaylistSongRecordsCompanion data) {
    return PlaylistSongRecord(
      playlistId: data.playlistId.present
          ? data.playlistId.value
          : this.playlistId,
      songId: data.songId.present ? data.songId.value : this.songId,
      position: data.position.present ? data.position.value : this.position,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistSongRecord(')
          ..write('playlistId: $playlistId, ')
          ..write('songId: $songId, ')
          ..write('position: $position, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(playlistId, songId, position, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaylistSongRecord &&
          other.playlistId == this.playlistId &&
          other.songId == this.songId &&
          other.position == this.position &&
          other.addedAt == this.addedAt);
}

class PlaylistSongRecordsCompanion extends UpdateCompanion<PlaylistSongRecord> {
  final Value<String> playlistId;
  final Value<String> songId;
  final Value<int> position;
  final Value<DateTime> addedAt;
  final Value<int> rowid;
  const PlaylistSongRecordsCompanion({
    this.playlistId = const Value.absent(),
    this.songId = const Value.absent(),
    this.position = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlaylistSongRecordsCompanion.insert({
    required String playlistId,
    required String songId,
    required int position,
    required DateTime addedAt,
    this.rowid = const Value.absent(),
  }) : playlistId = Value(playlistId),
       songId = Value(songId),
       position = Value(position),
       addedAt = Value(addedAt);
  static Insertable<PlaylistSongRecord> custom({
    Expression<String>? playlistId,
    Expression<String>? songId,
    Expression<int>? position,
    Expression<DateTime>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (playlistId != null) 'playlist_id': playlistId,
      if (songId != null) 'song_id': songId,
      if (position != null) 'position': position,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlaylistSongRecordsCompanion copyWith({
    Value<String>? playlistId,
    Value<String>? songId,
    Value<int>? position,
    Value<DateTime>? addedAt,
    Value<int>? rowid,
  }) {
    return PlaylistSongRecordsCompanion(
      playlistId: playlistId ?? this.playlistId,
      songId: songId ?? this.songId,
      position: position ?? this.position,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (playlistId.present) {
      map['playlist_id'] = Variable<String>(playlistId.value);
    }
    if (songId.present) {
      map['song_id'] = Variable<String>(songId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistSongRecordsCompanion(')
          ..write('playlistId: $playlistId, ')
          ..write('songId: $songId, ')
          ..write('position: $position, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SongRecordsTable songRecords = $SongRecordsTable(this);
  late final $LyricsDraftRecordsTable lyricsDraftRecords =
      $LyricsDraftRecordsTable(this);
  late final $PlaylistRecordsTable playlistRecords = $PlaylistRecordsTable(
    this,
  );
  late final $PlaylistSongRecordsTable playlistSongRecords =
      $PlaylistSongRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    songRecords,
    lyricsDraftRecords,
    playlistRecords,
    playlistSongRecords,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'playlist_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('playlist_song_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'song_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('playlist_song_records', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$SongRecordsTableCreateCompanionBuilder =
    SongRecordsCompanion Function({
      required String id,
      required String title,
      required String lyrics,
      Value<String> tagsJson,
      Value<String> tagExplanationsJson,
      Value<String> tagRecommendationsJson,
      Value<String> genre,
      Value<String> mood,
      Value<String> language,
      Value<String> vocalStyle,
      Value<String> originalPrompt,
      Value<String> musicPrompt,
      required String audioFilePath,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isFavorite,
      Value<int> durationSeconds,
      Value<String?> generationPromptId,
      Value<String?> workflowName,
      Value<String> sourceType,
      Value<String?> originalFileName,
      Value<int> rowid,
    });
typedef $$SongRecordsTableUpdateCompanionBuilder =
    SongRecordsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> lyrics,
      Value<String> tagsJson,
      Value<String> tagExplanationsJson,
      Value<String> tagRecommendationsJson,
      Value<String> genre,
      Value<String> mood,
      Value<String> language,
      Value<String> vocalStyle,
      Value<String> originalPrompt,
      Value<String> musicPrompt,
      Value<String> audioFilePath,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isFavorite,
      Value<int> durationSeconds,
      Value<String?> generationPromptId,
      Value<String?> workflowName,
      Value<String> sourceType,
      Value<String?> originalFileName,
      Value<int> rowid,
    });

final class $$SongRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $SongRecordsTable, SongRecord> {
  $$SongRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $PlaylistSongRecordsTable,
    List<PlaylistSongRecord>
  >
  _playlistSongRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.playlistSongRecords,
        aliasName: 'song_records__id__playlist_song_records__song_id',
      );

  $$PlaylistSongRecordsTableProcessedTableManager get playlistSongRecordsRefs {
    final manager = $$PlaylistSongRecordsTableTableManager(
      $_db,
      $_db.playlistSongRecords,
    ).filter((f) => f.songId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _playlistSongRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SongRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $SongRecordsTable> {
  $$SongRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lyrics => $composableBuilder(
    column: $table.lyrics,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagExplanationsJson => $composableBuilder(
    column: $table.tagExplanationsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagRecommendationsJson => $composableBuilder(
    column: $table.tagRecommendationsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genre => $composableBuilder(
    column: $table.genre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vocalStyle => $composableBuilder(
    column: $table.vocalStyle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalPrompt => $composableBuilder(
    column: $table.originalPrompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get musicPrompt => $composableBuilder(
    column: $table.musicPrompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioFilePath => $composableBuilder(
    column: $table.audioFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get generationPromptId => $composableBuilder(
    column: $table.generationPromptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workflowName => $composableBuilder(
    column: $table.workflowName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalFileName => $composableBuilder(
    column: $table.originalFileName,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> playlistSongRecordsRefs(
    Expression<bool> Function($$PlaylistSongRecordsTableFilterComposer f) f,
  ) {
    final $$PlaylistSongRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.playlistSongRecords,
      getReferencedColumn: (t) => t.songId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistSongRecordsTableFilterComposer(
            $db: $db,
            $table: $db.playlistSongRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SongRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $SongRecordsTable> {
  $$SongRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lyrics => $composableBuilder(
    column: $table.lyrics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagExplanationsJson => $composableBuilder(
    column: $table.tagExplanationsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagRecommendationsJson => $composableBuilder(
    column: $table.tagRecommendationsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genre => $composableBuilder(
    column: $table.genre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vocalStyle => $composableBuilder(
    column: $table.vocalStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalPrompt => $composableBuilder(
    column: $table.originalPrompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get musicPrompt => $composableBuilder(
    column: $table.musicPrompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioFilePath => $composableBuilder(
    column: $table.audioFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get generationPromptId => $composableBuilder(
    column: $table.generationPromptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workflowName => $composableBuilder(
    column: $table.workflowName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalFileName => $composableBuilder(
    column: $table.originalFileName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SongRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SongRecordsTable> {
  $$SongRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get lyrics =>
      $composableBuilder(column: $table.lyrics, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get tagExplanationsJson => $composableBuilder(
    column: $table.tagExplanationsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tagRecommendationsJson => $composableBuilder(
    column: $table.tagRecommendationsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get genre =>
      $composableBuilder(column: $table.genre, builder: (column) => column);

  GeneratedColumn<String> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get vocalStyle => $composableBuilder(
    column: $table.vocalStyle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originalPrompt => $composableBuilder(
    column: $table.originalPrompt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get musicPrompt => $composableBuilder(
    column: $table.musicPrompt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get audioFilePath => $composableBuilder(
    column: $table.audioFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get generationPromptId => $composableBuilder(
    column: $table.generationPromptId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get workflowName => $composableBuilder(
    column: $table.workflowName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originalFileName => $composableBuilder(
    column: $table.originalFileName,
    builder: (column) => column,
  );

  Expression<T> playlistSongRecordsRefs<T extends Object>(
    Expression<T> Function($$PlaylistSongRecordsTableAnnotationComposer a) f,
  ) {
    final $$PlaylistSongRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.playlistSongRecords,
          getReferencedColumn: (t) => t.songId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PlaylistSongRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.playlistSongRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SongRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SongRecordsTable,
          SongRecord,
          $$SongRecordsTableFilterComposer,
          $$SongRecordsTableOrderingComposer,
          $$SongRecordsTableAnnotationComposer,
          $$SongRecordsTableCreateCompanionBuilder,
          $$SongRecordsTableUpdateCompanionBuilder,
          (SongRecord, $$SongRecordsTableReferences),
          SongRecord,
          PrefetchHooks Function({bool playlistSongRecordsRefs})
        > {
  $$SongRecordsTableTableManager(_$AppDatabase db, $SongRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SongRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SongRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SongRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> lyrics = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> tagExplanationsJson = const Value.absent(),
                Value<String> tagRecommendationsJson = const Value.absent(),
                Value<String> genre = const Value.absent(),
                Value<String> mood = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> vocalStyle = const Value.absent(),
                Value<String> originalPrompt = const Value.absent(),
                Value<String> musicPrompt = const Value.absent(),
                Value<String> audioFilePath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<String?> generationPromptId = const Value.absent(),
                Value<String?> workflowName = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String?> originalFileName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SongRecordsCompanion(
                id: id,
                title: title,
                lyrics: lyrics,
                tagsJson: tagsJson,
                tagExplanationsJson: tagExplanationsJson,
                tagRecommendationsJson: tagRecommendationsJson,
                genre: genre,
                mood: mood,
                language: language,
                vocalStyle: vocalStyle,
                originalPrompt: originalPrompt,
                musicPrompt: musicPrompt,
                audioFilePath: audioFilePath,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isFavorite: isFavorite,
                durationSeconds: durationSeconds,
                generationPromptId: generationPromptId,
                workflowName: workflowName,
                sourceType: sourceType,
                originalFileName: originalFileName,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String lyrics,
                Value<String> tagsJson = const Value.absent(),
                Value<String> tagExplanationsJson = const Value.absent(),
                Value<String> tagRecommendationsJson = const Value.absent(),
                Value<String> genre = const Value.absent(),
                Value<String> mood = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> vocalStyle = const Value.absent(),
                Value<String> originalPrompt = const Value.absent(),
                Value<String> musicPrompt = const Value.absent(),
                required String audioFilePath,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isFavorite = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<String?> generationPromptId = const Value.absent(),
                Value<String?> workflowName = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String?> originalFileName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SongRecordsCompanion.insert(
                id: id,
                title: title,
                lyrics: lyrics,
                tagsJson: tagsJson,
                tagExplanationsJson: tagExplanationsJson,
                tagRecommendationsJson: tagRecommendationsJson,
                genre: genre,
                mood: mood,
                language: language,
                vocalStyle: vocalStyle,
                originalPrompt: originalPrompt,
                musicPrompt: musicPrompt,
                audioFilePath: audioFilePath,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isFavorite: isFavorite,
                durationSeconds: durationSeconds,
                generationPromptId: generationPromptId,
                workflowName: workflowName,
                sourceType: sourceType,
                originalFileName: originalFileName,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SongRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({playlistSongRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (playlistSongRecordsRefs) db.playlistSongRecords,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (playlistSongRecordsRefs)
                    await $_getPrefetchedData<
                      SongRecord,
                      $SongRecordsTable,
                      PlaylistSongRecord
                    >(
                      currentTable: table,
                      referencedTable: $$SongRecordsTableReferences
                          ._playlistSongRecordsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SongRecordsTableReferences(
                            db,
                            table,
                            p0,
                          ).playlistSongRecordsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.songId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SongRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SongRecordsTable,
      SongRecord,
      $$SongRecordsTableFilterComposer,
      $$SongRecordsTableOrderingComposer,
      $$SongRecordsTableAnnotationComposer,
      $$SongRecordsTableCreateCompanionBuilder,
      $$SongRecordsTableUpdateCompanionBuilder,
      (SongRecord, $$SongRecordsTableReferences),
      SongRecord,
      PrefetchHooks Function({bool playlistSongRecordsRefs})
    >;
typedef $$LyricsDraftRecordsTableCreateCompanionBuilder =
    LyricsDraftRecordsCompanion Function({
      required String id,
      Value<String> prompt,
      Value<String> tone,
      Value<String> title,
      Value<String> lyrics,
      Value<String> tagsJson,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$LyricsDraftRecordsTableUpdateCompanionBuilder =
    LyricsDraftRecordsCompanion Function({
      Value<String> id,
      Value<String> prompt,
      Value<String> tone,
      Value<String> title,
      Value<String> lyrics,
      Value<String> tagsJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LyricsDraftRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $LyricsDraftRecordsTable> {
  $$LyricsDraftRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tone => $composableBuilder(
    column: $table.tone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lyrics => $composableBuilder(
    column: $table.lyrics,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LyricsDraftRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $LyricsDraftRecordsTable> {
  $$LyricsDraftRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tone => $composableBuilder(
    column: $table.tone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lyrics => $composableBuilder(
    column: $table.lyrics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LyricsDraftRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LyricsDraftRecordsTable> {
  $$LyricsDraftRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get prompt =>
      $composableBuilder(column: $table.prompt, builder: (column) => column);

  GeneratedColumn<String> get tone =>
      $composableBuilder(column: $table.tone, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get lyrics =>
      $composableBuilder(column: $table.lyrics, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LyricsDraftRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LyricsDraftRecordsTable,
          LyricsDraftRecord,
          $$LyricsDraftRecordsTableFilterComposer,
          $$LyricsDraftRecordsTableOrderingComposer,
          $$LyricsDraftRecordsTableAnnotationComposer,
          $$LyricsDraftRecordsTableCreateCompanionBuilder,
          $$LyricsDraftRecordsTableUpdateCompanionBuilder,
          (
            LyricsDraftRecord,
            BaseReferences<
              _$AppDatabase,
              $LyricsDraftRecordsTable,
              LyricsDraftRecord
            >,
          ),
          LyricsDraftRecord,
          PrefetchHooks Function()
        > {
  $$LyricsDraftRecordsTableTableManager(
    _$AppDatabase db,
    $LyricsDraftRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LyricsDraftRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LyricsDraftRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LyricsDraftRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> prompt = const Value.absent(),
                Value<String> tone = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> lyrics = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LyricsDraftRecordsCompanion(
                id: id,
                prompt: prompt,
                tone: tone,
                title: title,
                lyrics: lyrics,
                tagsJson: tagsJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> prompt = const Value.absent(),
                Value<String> tone = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> lyrics = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LyricsDraftRecordsCompanion.insert(
                id: id,
                prompt: prompt,
                tone: tone,
                title: title,
                lyrics: lyrics,
                tagsJson: tagsJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LyricsDraftRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LyricsDraftRecordsTable,
      LyricsDraftRecord,
      $$LyricsDraftRecordsTableFilterComposer,
      $$LyricsDraftRecordsTableOrderingComposer,
      $$LyricsDraftRecordsTableAnnotationComposer,
      $$LyricsDraftRecordsTableCreateCompanionBuilder,
      $$LyricsDraftRecordsTableUpdateCompanionBuilder,
      (
        LyricsDraftRecord,
        BaseReferences<
          _$AppDatabase,
          $LyricsDraftRecordsTable,
          LyricsDraftRecord
        >,
      ),
      LyricsDraftRecord,
      PrefetchHooks Function()
    >;
typedef $$PlaylistRecordsTableCreateCompanionBuilder =
    PlaylistRecordsCompanion Function({
      required String id,
      required String name,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$PlaylistRecordsTableUpdateCompanionBuilder =
    PlaylistRecordsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$PlaylistRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $PlaylistRecordsTable, PlaylistRecord> {
  $$PlaylistRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $PlaylistSongRecordsTable,
    List<PlaylistSongRecord>
  >
  _playlistSongRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.playlistSongRecords,
        aliasName: 'playlist_records__id__playlist_song_records__playlist_id',
      );

  $$PlaylistSongRecordsTableProcessedTableManager get playlistSongRecordsRefs {
    final manager = $$PlaylistSongRecordsTableTableManager(
      $_db,
      $_db.playlistSongRecords,
    ).filter((f) => f.playlistId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _playlistSongRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlaylistRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistRecordsTable> {
  $$PlaylistRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> playlistSongRecordsRefs(
    Expression<bool> Function($$PlaylistSongRecordsTableFilterComposer f) f,
  ) {
    final $$PlaylistSongRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.playlistSongRecords,
      getReferencedColumn: (t) => t.playlistId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistSongRecordsTableFilterComposer(
            $db: $db,
            $table: $db.playlistSongRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlaylistRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistRecordsTable> {
  $$PlaylistRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlaylistRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistRecordsTable> {
  $$PlaylistRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> playlistSongRecordsRefs<T extends Object>(
    Expression<T> Function($$PlaylistSongRecordsTableAnnotationComposer a) f,
  ) {
    final $$PlaylistSongRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.playlistSongRecords,
          getReferencedColumn: (t) => t.playlistId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PlaylistSongRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.playlistSongRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PlaylistRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaylistRecordsTable,
          PlaylistRecord,
          $$PlaylistRecordsTableFilterComposer,
          $$PlaylistRecordsTableOrderingComposer,
          $$PlaylistRecordsTableAnnotationComposer,
          $$PlaylistRecordsTableCreateCompanionBuilder,
          $$PlaylistRecordsTableUpdateCompanionBuilder,
          (PlaylistRecord, $$PlaylistRecordsTableReferences),
          PlaylistRecord,
          PrefetchHooks Function({bool playlistSongRecordsRefs})
        > {
  $$PlaylistRecordsTableTableManager(
    _$AppDatabase db,
    $PlaylistRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaylistRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlaylistRecordsCompanion(
                id: id,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PlaylistRecordsCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlaylistRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({playlistSongRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (playlistSongRecordsRefs) db.playlistSongRecords,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (playlistSongRecordsRefs)
                    await $_getPrefetchedData<
                      PlaylistRecord,
                      $PlaylistRecordsTable,
                      PlaylistSongRecord
                    >(
                      currentTable: table,
                      referencedTable: $$PlaylistRecordsTableReferences
                          ._playlistSongRecordsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PlaylistRecordsTableReferences(
                            db,
                            table,
                            p0,
                          ).playlistSongRecordsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.playlistId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PlaylistRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaylistRecordsTable,
      PlaylistRecord,
      $$PlaylistRecordsTableFilterComposer,
      $$PlaylistRecordsTableOrderingComposer,
      $$PlaylistRecordsTableAnnotationComposer,
      $$PlaylistRecordsTableCreateCompanionBuilder,
      $$PlaylistRecordsTableUpdateCompanionBuilder,
      (PlaylistRecord, $$PlaylistRecordsTableReferences),
      PlaylistRecord,
      PrefetchHooks Function({bool playlistSongRecordsRefs})
    >;
typedef $$PlaylistSongRecordsTableCreateCompanionBuilder =
    PlaylistSongRecordsCompanion Function({
      required String playlistId,
      required String songId,
      required int position,
      required DateTime addedAt,
      Value<int> rowid,
    });
typedef $$PlaylistSongRecordsTableUpdateCompanionBuilder =
    PlaylistSongRecordsCompanion Function({
      Value<String> playlistId,
      Value<String> songId,
      Value<int> position,
      Value<DateTime> addedAt,
      Value<int> rowid,
    });

final class $$PlaylistSongRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PlaylistSongRecordsTable,
          PlaylistSongRecord
        > {
  $$PlaylistSongRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlaylistRecordsTable _playlistIdTable(_$AppDatabase db) => db
      .playlistRecords
      .createAlias('playlist_song_records__playlist_id__playlist_records__id');

  $$PlaylistRecordsTableProcessedTableManager get playlistId {
    final $_column = $_itemColumn<String>('playlist_id')!;

    final manager = $$PlaylistRecordsTableTableManager(
      $_db,
      $_db.playlistRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_playlistIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SongRecordsTable _songIdTable(_$AppDatabase db) => db.songRecords
      .createAlias('playlist_song_records__song_id__song_records__id');

  $$SongRecordsTableProcessedTableManager get songId {
    final $_column = $_itemColumn<String>('song_id')!;

    final manager = $$SongRecordsTableTableManager(
      $_db,
      $_db.songRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_songIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlaylistSongRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistSongRecordsTable> {
  $$PlaylistSongRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PlaylistRecordsTableFilterComposer get playlistId {
    final $$PlaylistRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlistRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistRecordsTableFilterComposer(
            $db: $db,
            $table: $db.playlistRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SongRecordsTableFilterComposer get songId {
    final $$SongRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongRecordsTableFilterComposer(
            $db: $db,
            $table: $db.songRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistSongRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistSongRecordsTable> {
  $$PlaylistSongRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlaylistRecordsTableOrderingComposer get playlistId {
    final $$PlaylistRecordsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlistRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistRecordsTableOrderingComposer(
            $db: $db,
            $table: $db.playlistRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SongRecordsTableOrderingComposer get songId {
    final $$SongRecordsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongRecordsTableOrderingComposer(
            $db: $db,
            $table: $db.songRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistSongRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistSongRecordsTable> {
  $$PlaylistSongRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  $$PlaylistRecordsTableAnnotationComposer get playlistId {
    final $$PlaylistRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlistRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.playlistRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SongRecordsTableAnnotationComposer get songId {
    final $$SongRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.songRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistSongRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaylistSongRecordsTable,
          PlaylistSongRecord,
          $$PlaylistSongRecordsTableFilterComposer,
          $$PlaylistSongRecordsTableOrderingComposer,
          $$PlaylistSongRecordsTableAnnotationComposer,
          $$PlaylistSongRecordsTableCreateCompanionBuilder,
          $$PlaylistSongRecordsTableUpdateCompanionBuilder,
          (PlaylistSongRecord, $$PlaylistSongRecordsTableReferences),
          PlaylistSongRecord,
          PrefetchHooks Function({bool playlistId, bool songId})
        > {
  $$PlaylistSongRecordsTableTableManager(
    _$AppDatabase db,
    $PlaylistSongRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistSongRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistSongRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PlaylistSongRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> playlistId = const Value.absent(),
                Value<String> songId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlaylistSongRecordsCompanion(
                playlistId: playlistId,
                songId: songId,
                position: position,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String playlistId,
                required String songId,
                required int position,
                required DateTime addedAt,
                Value<int> rowid = const Value.absent(),
              }) => PlaylistSongRecordsCompanion.insert(
                playlistId: playlistId,
                songId: songId,
                position: position,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlaylistSongRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({playlistId = false, songId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (playlistId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.playlistId,
                                referencedTable:
                                    $$PlaylistSongRecordsTableReferences
                                        ._playlistIdTable(db),
                                referencedColumn:
                                    $$PlaylistSongRecordsTableReferences
                                        ._playlistIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (songId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.songId,
                                referencedTable:
                                    $$PlaylistSongRecordsTableReferences
                                        ._songIdTable(db),
                                referencedColumn:
                                    $$PlaylistSongRecordsTableReferences
                                        ._songIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PlaylistSongRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaylistSongRecordsTable,
      PlaylistSongRecord,
      $$PlaylistSongRecordsTableFilterComposer,
      $$PlaylistSongRecordsTableOrderingComposer,
      $$PlaylistSongRecordsTableAnnotationComposer,
      $$PlaylistSongRecordsTableCreateCompanionBuilder,
      $$PlaylistSongRecordsTableUpdateCompanionBuilder,
      (PlaylistSongRecord, $$PlaylistSongRecordsTableReferences),
      PlaylistSongRecord,
      PrefetchHooks Function({bool playlistId, bool songId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SongRecordsTableTableManager get songRecords =>
      $$SongRecordsTableTableManager(_db, _db.songRecords);
  $$LyricsDraftRecordsTableTableManager get lyricsDraftRecords =>
      $$LyricsDraftRecordsTableTableManager(_db, _db.lyricsDraftRecords);
  $$PlaylistRecordsTableTableManager get playlistRecords =>
      $$PlaylistRecordsTableTableManager(_db, _db.playlistRecords);
  $$PlaylistSongRecordsTableTableManager get playlistSongRecords =>
      $$PlaylistSongRecordsTableTableManager(_db, _db.playlistSongRecords);
}
