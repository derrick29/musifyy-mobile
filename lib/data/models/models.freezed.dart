// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TagRecommendation {

 String get description; List<String> get tags;
/// Create a copy of TagRecommendation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagRecommendationCopyWith<TagRecommendation> get copyWith => _$TagRecommendationCopyWithImpl<TagRecommendation>(this as TagRecommendation, _$identity);

  /// Serializes this TagRecommendation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagRecommendation&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.tags, tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,description,const DeepCollectionEquality().hash(tags));

@override
String toString() {
  return 'TagRecommendation(description: $description, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $TagRecommendationCopyWith<$Res>  {
  factory $TagRecommendationCopyWith(TagRecommendation value, $Res Function(TagRecommendation) _then) = _$TagRecommendationCopyWithImpl;
@useResult
$Res call({
 String description, List<String> tags
});




}
/// @nodoc
class _$TagRecommendationCopyWithImpl<$Res>
    implements $TagRecommendationCopyWith<$Res> {
  _$TagRecommendationCopyWithImpl(this._self, this._then);

  final TagRecommendation _self;
  final $Res Function(TagRecommendation) _then;

/// Create a copy of TagRecommendation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? description = null,Object? tags = null,}) {
  return _then(_self.copyWith(
description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [TagRecommendation].
extension TagRecommendationPatterns on TagRecommendation {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagRecommendation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagRecommendation() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagRecommendation value)  $default,){
final _that = this;
switch (_that) {
case _TagRecommendation():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagRecommendation value)?  $default,){
final _that = this;
switch (_that) {
case _TagRecommendation() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String description,  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagRecommendation() when $default != null:
return $default(_that.description,_that.tags);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String description,  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _TagRecommendation():
return $default(_that.description,_that.tags);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String description,  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _TagRecommendation() when $default != null:
return $default(_that.description,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagRecommendation implements TagRecommendation {
  const _TagRecommendation({required this.description, final  List<String> tags = const <String>[]}): _tags = tags;
  factory _TagRecommendation.fromJson(Map<String, dynamic> json) => _$TagRecommendationFromJson(json);

@override final  String description;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of TagRecommendation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagRecommendationCopyWith<_TagRecommendation> get copyWith => __$TagRecommendationCopyWithImpl<_TagRecommendation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagRecommendationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagRecommendation&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,description,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'TagRecommendation(description: $description, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$TagRecommendationCopyWith<$Res> implements $TagRecommendationCopyWith<$Res> {
  factory _$TagRecommendationCopyWith(_TagRecommendation value, $Res Function(_TagRecommendation) _then) = __$TagRecommendationCopyWithImpl;
@override @useResult
$Res call({
 String description, List<String> tags
});




}
/// @nodoc
class __$TagRecommendationCopyWithImpl<$Res>
    implements _$TagRecommendationCopyWith<$Res> {
  __$TagRecommendationCopyWithImpl(this._self, this._then);

  final _TagRecommendation _self;
  final $Res Function(_TagRecommendation) _then;

/// Create a copy of TagRecommendation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? description = null,Object? tags = null,}) {
  return _then(_TagRecommendation(
description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$Song {

 String get id; String get title; String get lyrics; List<String> get tags; Map<String, String> get tagExplanations; List<TagRecommendation> get tagRecommendations; String get genre; String get mood; String get language; String get vocalStyle; String get originalPrompt; String get musicPrompt; String get audioFilePath; DateTime get createdAt; DateTime get updatedAt; bool get isFavorite; int get durationSeconds; String? get generationPromptId; String? get workflowName; SongSourceType get sourceType; String? get originalFileName;
/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongCopyWith<Song> get copyWith => _$SongCopyWithImpl<Song>(this as Song, _$identity);

  /// Serializes this Song to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Song&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.tagExplanations, tagExplanations)&&const DeepCollectionEquality().equals(other.tagRecommendations, tagRecommendations)&&(identical(other.genre, genre) || other.genre == genre)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.language, language) || other.language == language)&&(identical(other.vocalStyle, vocalStyle) || other.vocalStyle == vocalStyle)&&(identical(other.originalPrompt, originalPrompt) || other.originalPrompt == originalPrompt)&&(identical(other.musicPrompt, musicPrompt) || other.musicPrompt == musicPrompt)&&(identical(other.audioFilePath, audioFilePath) || other.audioFilePath == audioFilePath)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.generationPromptId, generationPromptId) || other.generationPromptId == generationPromptId)&&(identical(other.workflowName, workflowName) || other.workflowName == workflowName)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.originalFileName, originalFileName) || other.originalFileName == originalFileName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,title,lyrics,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(tagExplanations),const DeepCollectionEquality().hash(tagRecommendations),genre,mood,language,vocalStyle,originalPrompt,musicPrompt,audioFilePath,createdAt,updatedAt,isFavorite,durationSeconds,generationPromptId,workflowName,sourceType,originalFileName]);

@override
String toString() {
  return 'Song(id: $id, title: $title, lyrics: $lyrics, tags: $tags, tagExplanations: $tagExplanations, tagRecommendations: $tagRecommendations, genre: $genre, mood: $mood, language: $language, vocalStyle: $vocalStyle, originalPrompt: $originalPrompt, musicPrompt: $musicPrompt, audioFilePath: $audioFilePath, createdAt: $createdAt, updatedAt: $updatedAt, isFavorite: $isFavorite, durationSeconds: $durationSeconds, generationPromptId: $generationPromptId, workflowName: $workflowName, sourceType: $sourceType, originalFileName: $originalFileName)';
}


}

/// @nodoc
abstract mixin class $SongCopyWith<$Res>  {
  factory $SongCopyWith(Song value, $Res Function(Song) _then) = _$SongCopyWithImpl;
@useResult
$Res call({
 String id, String title, String lyrics, List<String> tags, Map<String, String> tagExplanations, List<TagRecommendation> tagRecommendations, String genre, String mood, String language, String vocalStyle, String originalPrompt, String musicPrompt, String audioFilePath, DateTime createdAt, DateTime updatedAt, bool isFavorite, int durationSeconds, String? generationPromptId, String? workflowName, SongSourceType sourceType, String? originalFileName
});




}
/// @nodoc
class _$SongCopyWithImpl<$Res>
    implements $SongCopyWith<$Res> {
  _$SongCopyWithImpl(this._self, this._then);

  final Song _self;
  final $Res Function(Song) _then;

/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? lyrics = null,Object? tags = null,Object? tagExplanations = null,Object? tagRecommendations = null,Object? genre = null,Object? mood = null,Object? language = null,Object? vocalStyle = null,Object? originalPrompt = null,Object? musicPrompt = null,Object? audioFilePath = null,Object? createdAt = null,Object? updatedAt = null,Object? isFavorite = null,Object? durationSeconds = null,Object? generationPromptId = freezed,Object? workflowName = freezed,Object? sourceType = null,Object? originalFileName = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,tagExplanations: null == tagExplanations ? _self.tagExplanations : tagExplanations // ignore: cast_nullable_to_non_nullable
as Map<String, String>,tagRecommendations: null == tagRecommendations ? _self.tagRecommendations : tagRecommendations // ignore: cast_nullable_to_non_nullable
as List<TagRecommendation>,genre: null == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,vocalStyle: null == vocalStyle ? _self.vocalStyle : vocalStyle // ignore: cast_nullable_to_non_nullable
as String,originalPrompt: null == originalPrompt ? _self.originalPrompt : originalPrompt // ignore: cast_nullable_to_non_nullable
as String,musicPrompt: null == musicPrompt ? _self.musicPrompt : musicPrompt // ignore: cast_nullable_to_non_nullable
as String,audioFilePath: null == audioFilePath ? _self.audioFilePath : audioFilePath // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,generationPromptId: freezed == generationPromptId ? _self.generationPromptId : generationPromptId // ignore: cast_nullable_to_non_nullable
as String?,workflowName: freezed == workflowName ? _self.workflowName : workflowName // ignore: cast_nullable_to_non_nullable
as String?,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as SongSourceType,originalFileName: freezed == originalFileName ? _self.originalFileName : originalFileName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Song].
extension SongPatterns on Song {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Song value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Song value)  $default,){
final _that = this;
switch (_that) {
case _Song():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Song value)?  $default,){
final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String lyrics,  List<String> tags,  Map<String, String> tagExplanations,  List<TagRecommendation> tagRecommendations,  String genre,  String mood,  String language,  String vocalStyle,  String originalPrompt,  String musicPrompt,  String audioFilePath,  DateTime createdAt,  DateTime updatedAt,  bool isFavorite,  int durationSeconds,  String? generationPromptId,  String? workflowName,  SongSourceType sourceType,  String? originalFileName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that.id,_that.title,_that.lyrics,_that.tags,_that.tagExplanations,_that.tagRecommendations,_that.genre,_that.mood,_that.language,_that.vocalStyle,_that.originalPrompt,_that.musicPrompt,_that.audioFilePath,_that.createdAt,_that.updatedAt,_that.isFavorite,_that.durationSeconds,_that.generationPromptId,_that.workflowName,_that.sourceType,_that.originalFileName);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String lyrics,  List<String> tags,  Map<String, String> tagExplanations,  List<TagRecommendation> tagRecommendations,  String genre,  String mood,  String language,  String vocalStyle,  String originalPrompt,  String musicPrompt,  String audioFilePath,  DateTime createdAt,  DateTime updatedAt,  bool isFavorite,  int durationSeconds,  String? generationPromptId,  String? workflowName,  SongSourceType sourceType,  String? originalFileName)  $default,) {final _that = this;
switch (_that) {
case _Song():
return $default(_that.id,_that.title,_that.lyrics,_that.tags,_that.tagExplanations,_that.tagRecommendations,_that.genre,_that.mood,_that.language,_that.vocalStyle,_that.originalPrompt,_that.musicPrompt,_that.audioFilePath,_that.createdAt,_that.updatedAt,_that.isFavorite,_that.durationSeconds,_that.generationPromptId,_that.workflowName,_that.sourceType,_that.originalFileName);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String lyrics,  List<String> tags,  Map<String, String> tagExplanations,  List<TagRecommendation> tagRecommendations,  String genre,  String mood,  String language,  String vocalStyle,  String originalPrompt,  String musicPrompt,  String audioFilePath,  DateTime createdAt,  DateTime updatedAt,  bool isFavorite,  int durationSeconds,  String? generationPromptId,  String? workflowName,  SongSourceType sourceType,  String? originalFileName)?  $default,) {final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that.id,_that.title,_that.lyrics,_that.tags,_that.tagExplanations,_that.tagRecommendations,_that.genre,_that.mood,_that.language,_that.vocalStyle,_that.originalPrompt,_that.musicPrompt,_that.audioFilePath,_that.createdAt,_that.updatedAt,_that.isFavorite,_that.durationSeconds,_that.generationPromptId,_that.workflowName,_that.sourceType,_that.originalFileName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Song implements Song {
  const _Song({required this.id, required this.title, required this.lyrics, final  List<String> tags = const <String>[], final  Map<String, String> tagExplanations = const <String, String>{}, final  List<TagRecommendation> tagRecommendations = const <TagRecommendation>[], this.genre = '', this.mood = '', this.language = '', this.vocalStyle = '', this.originalPrompt = '', this.musicPrompt = '', required this.audioFilePath, required this.createdAt, required this.updatedAt, this.isFavorite = false, this.durationSeconds = 180, this.generationPromptId, this.workflowName, this.sourceType = SongSourceType.generated, this.originalFileName}): _tags = tags,_tagExplanations = tagExplanations,_tagRecommendations = tagRecommendations;
  factory _Song.fromJson(Map<String, dynamic> json) => _$SongFromJson(json);

@override final  String id;
@override final  String title;
@override final  String lyrics;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  Map<String, String> _tagExplanations;
@override@JsonKey() Map<String, String> get tagExplanations {
  if (_tagExplanations is EqualUnmodifiableMapView) return _tagExplanations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tagExplanations);
}

 final  List<TagRecommendation> _tagRecommendations;
@override@JsonKey() List<TagRecommendation> get tagRecommendations {
  if (_tagRecommendations is EqualUnmodifiableListView) return _tagRecommendations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagRecommendations);
}

@override@JsonKey() final  String genre;
@override@JsonKey() final  String mood;
@override@JsonKey() final  String language;
@override@JsonKey() final  String vocalStyle;
@override@JsonKey() final  String originalPrompt;
@override@JsonKey() final  String musicPrompt;
@override final  String audioFilePath;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  bool isFavorite;
@override@JsonKey() final  int durationSeconds;
@override final  String? generationPromptId;
@override final  String? workflowName;
@override@JsonKey() final  SongSourceType sourceType;
@override final  String? originalFileName;

/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SongCopyWith<_Song> get copyWith => __$SongCopyWithImpl<_Song>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SongToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Song&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._tagExplanations, _tagExplanations)&&const DeepCollectionEquality().equals(other._tagRecommendations, _tagRecommendations)&&(identical(other.genre, genre) || other.genre == genre)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.language, language) || other.language == language)&&(identical(other.vocalStyle, vocalStyle) || other.vocalStyle == vocalStyle)&&(identical(other.originalPrompt, originalPrompt) || other.originalPrompt == originalPrompt)&&(identical(other.musicPrompt, musicPrompt) || other.musicPrompt == musicPrompt)&&(identical(other.audioFilePath, audioFilePath) || other.audioFilePath == audioFilePath)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.generationPromptId, generationPromptId) || other.generationPromptId == generationPromptId)&&(identical(other.workflowName, workflowName) || other.workflowName == workflowName)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.originalFileName, originalFileName) || other.originalFileName == originalFileName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,title,lyrics,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_tagExplanations),const DeepCollectionEquality().hash(_tagRecommendations),genre,mood,language,vocalStyle,originalPrompt,musicPrompt,audioFilePath,createdAt,updatedAt,isFavorite,durationSeconds,generationPromptId,workflowName,sourceType,originalFileName]);

@override
String toString() {
  return 'Song(id: $id, title: $title, lyrics: $lyrics, tags: $tags, tagExplanations: $tagExplanations, tagRecommendations: $tagRecommendations, genre: $genre, mood: $mood, language: $language, vocalStyle: $vocalStyle, originalPrompt: $originalPrompt, musicPrompt: $musicPrompt, audioFilePath: $audioFilePath, createdAt: $createdAt, updatedAt: $updatedAt, isFavorite: $isFavorite, durationSeconds: $durationSeconds, generationPromptId: $generationPromptId, workflowName: $workflowName, sourceType: $sourceType, originalFileName: $originalFileName)';
}


}

/// @nodoc
abstract mixin class _$SongCopyWith<$Res> implements $SongCopyWith<$Res> {
  factory _$SongCopyWith(_Song value, $Res Function(_Song) _then) = __$SongCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String lyrics, List<String> tags, Map<String, String> tagExplanations, List<TagRecommendation> tagRecommendations, String genre, String mood, String language, String vocalStyle, String originalPrompt, String musicPrompt, String audioFilePath, DateTime createdAt, DateTime updatedAt, bool isFavorite, int durationSeconds, String? generationPromptId, String? workflowName, SongSourceType sourceType, String? originalFileName
});




}
/// @nodoc
class __$SongCopyWithImpl<$Res>
    implements _$SongCopyWith<$Res> {
  __$SongCopyWithImpl(this._self, this._then);

  final _Song _self;
  final $Res Function(_Song) _then;

/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? lyrics = null,Object? tags = null,Object? tagExplanations = null,Object? tagRecommendations = null,Object? genre = null,Object? mood = null,Object? language = null,Object? vocalStyle = null,Object? originalPrompt = null,Object? musicPrompt = null,Object? audioFilePath = null,Object? createdAt = null,Object? updatedAt = null,Object? isFavorite = null,Object? durationSeconds = null,Object? generationPromptId = freezed,Object? workflowName = freezed,Object? sourceType = null,Object? originalFileName = freezed,}) {
  return _then(_Song(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,tagExplanations: null == tagExplanations ? _self._tagExplanations : tagExplanations // ignore: cast_nullable_to_non_nullable
as Map<String, String>,tagRecommendations: null == tagRecommendations ? _self._tagRecommendations : tagRecommendations // ignore: cast_nullable_to_non_nullable
as List<TagRecommendation>,genre: null == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,vocalStyle: null == vocalStyle ? _self.vocalStyle : vocalStyle // ignore: cast_nullable_to_non_nullable
as String,originalPrompt: null == originalPrompt ? _self.originalPrompt : originalPrompt // ignore: cast_nullable_to_non_nullable
as String,musicPrompt: null == musicPrompt ? _self.musicPrompt : musicPrompt // ignore: cast_nullable_to_non_nullable
as String,audioFilePath: null == audioFilePath ? _self.audioFilePath : audioFilePath // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,generationPromptId: freezed == generationPromptId ? _self.generationPromptId : generationPromptId // ignore: cast_nullable_to_non_nullable
as String?,workflowName: freezed == workflowName ? _self.workflowName : workflowName // ignore: cast_nullable_to_non_nullable
as String?,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as SongSourceType,originalFileName: freezed == originalFileName ? _self.originalFileName : originalFileName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Playlist {

 String get id; String get name; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of Playlist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaylistCopyWith<Playlist> get copyWith => _$PlaylistCopyWithImpl<Playlist>(this as Playlist, _$identity);

  /// Serializes this Playlist to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Playlist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,createdAt,updatedAt);

@override
String toString() {
  return 'Playlist(id: $id, name: $name, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $PlaylistCopyWith<$Res>  {
  factory $PlaylistCopyWith(Playlist value, $Res Function(Playlist) _then) = _$PlaylistCopyWithImpl;
@useResult
$Res call({
 String id, String name, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$PlaylistCopyWithImpl<$Res>
    implements $PlaylistCopyWith<$Res> {
  _$PlaylistCopyWithImpl(this._self, this._then);

  final Playlist _self;
  final $Res Function(Playlist) _then;

/// Create a copy of Playlist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Playlist].
extension PlaylistPatterns on Playlist {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Playlist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Playlist() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Playlist value)  $default,){
final _that = this;
switch (_that) {
case _Playlist():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Playlist value)?  $default,){
final _that = this;
switch (_that) {
case _Playlist() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Playlist() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Playlist():
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Playlist() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Playlist implements Playlist {
  const _Playlist({required this.id, required this.name, required this.createdAt, required this.updatedAt});
  factory _Playlist.fromJson(Map<String, dynamic> json) => _$PlaylistFromJson(json);

@override final  String id;
@override final  String name;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of Playlist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaylistCopyWith<_Playlist> get copyWith => __$PlaylistCopyWithImpl<_Playlist>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaylistToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Playlist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,createdAt,updatedAt);

@override
String toString() {
  return 'Playlist(id: $id, name: $name, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PlaylistCopyWith<$Res> implements $PlaylistCopyWith<$Res> {
  factory _$PlaylistCopyWith(_Playlist value, $Res Function(_Playlist) _then) = __$PlaylistCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$PlaylistCopyWithImpl<$Res>
    implements _$PlaylistCopyWith<$Res> {
  __$PlaylistCopyWithImpl(this._self, this._then);

  final _Playlist _self;
  final $Res Function(_Playlist) _then;

/// Create a copy of Playlist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Playlist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$SongGenerationRequest {

 String get prompt; List<String> get genres; List<String> get moods; String get language; String get vocalStyle; int get durationSeconds; String? get currentTitle; String? get currentLyrics; List<String> get currentTags; GenerationOperation get operation;
/// Create a copy of SongGenerationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongGenerationRequestCopyWith<SongGenerationRequest> get copyWith => _$SongGenerationRequestCopyWithImpl<SongGenerationRequest>(this as SongGenerationRequest, _$identity);

  /// Serializes this SongGenerationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SongGenerationRequest&&(identical(other.prompt, prompt) || other.prompt == prompt)&&const DeepCollectionEquality().equals(other.genres, genres)&&const DeepCollectionEquality().equals(other.moods, moods)&&(identical(other.language, language) || other.language == language)&&(identical(other.vocalStyle, vocalStyle) || other.vocalStyle == vocalStyle)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.currentTitle, currentTitle) || other.currentTitle == currentTitle)&&(identical(other.currentLyrics, currentLyrics) || other.currentLyrics == currentLyrics)&&const DeepCollectionEquality().equals(other.currentTags, currentTags)&&(identical(other.operation, operation) || other.operation == operation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,prompt,const DeepCollectionEquality().hash(genres),const DeepCollectionEquality().hash(moods),language,vocalStyle,durationSeconds,currentTitle,currentLyrics,const DeepCollectionEquality().hash(currentTags),operation);

@override
String toString() {
  return 'SongGenerationRequest(prompt: $prompt, genres: $genres, moods: $moods, language: $language, vocalStyle: $vocalStyle, durationSeconds: $durationSeconds, currentTitle: $currentTitle, currentLyrics: $currentLyrics, currentTags: $currentTags, operation: $operation)';
}


}

/// @nodoc
abstract mixin class $SongGenerationRequestCopyWith<$Res>  {
  factory $SongGenerationRequestCopyWith(SongGenerationRequest value, $Res Function(SongGenerationRequest) _then) = _$SongGenerationRequestCopyWithImpl;
@useResult
$Res call({
 String prompt, List<String> genres, List<String> moods, String language, String vocalStyle, int durationSeconds, String? currentTitle, String? currentLyrics, List<String> currentTags, GenerationOperation operation
});




}
/// @nodoc
class _$SongGenerationRequestCopyWithImpl<$Res>
    implements $SongGenerationRequestCopyWith<$Res> {
  _$SongGenerationRequestCopyWithImpl(this._self, this._then);

  final SongGenerationRequest _self;
  final $Res Function(SongGenerationRequest) _then;

/// Create a copy of SongGenerationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? prompt = null,Object? genres = null,Object? moods = null,Object? language = null,Object? vocalStyle = null,Object? durationSeconds = null,Object? currentTitle = freezed,Object? currentLyrics = freezed,Object? currentTags = null,Object? operation = null,}) {
  return _then(_self.copyWith(
prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,moods: null == moods ? _self.moods : moods // ignore: cast_nullable_to_non_nullable
as List<String>,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,vocalStyle: null == vocalStyle ? _self.vocalStyle : vocalStyle // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,currentTitle: freezed == currentTitle ? _self.currentTitle : currentTitle // ignore: cast_nullable_to_non_nullable
as String?,currentLyrics: freezed == currentLyrics ? _self.currentLyrics : currentLyrics // ignore: cast_nullable_to_non_nullable
as String?,currentTags: null == currentTags ? _self.currentTags : currentTags // ignore: cast_nullable_to_non_nullable
as List<String>,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as GenerationOperation,
  ));
}

}


/// Adds pattern-matching-related methods to [SongGenerationRequest].
extension SongGenerationRequestPatterns on SongGenerationRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SongGenerationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SongGenerationRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SongGenerationRequest value)  $default,){
final _that = this;
switch (_that) {
case _SongGenerationRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SongGenerationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SongGenerationRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String prompt,  List<String> genres,  List<String> moods,  String language,  String vocalStyle,  int durationSeconds,  String? currentTitle,  String? currentLyrics,  List<String> currentTags,  GenerationOperation operation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SongGenerationRequest() when $default != null:
return $default(_that.prompt,_that.genres,_that.moods,_that.language,_that.vocalStyle,_that.durationSeconds,_that.currentTitle,_that.currentLyrics,_that.currentTags,_that.operation);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String prompt,  List<String> genres,  List<String> moods,  String language,  String vocalStyle,  int durationSeconds,  String? currentTitle,  String? currentLyrics,  List<String> currentTags,  GenerationOperation operation)  $default,) {final _that = this;
switch (_that) {
case _SongGenerationRequest():
return $default(_that.prompt,_that.genres,_that.moods,_that.language,_that.vocalStyle,_that.durationSeconds,_that.currentTitle,_that.currentLyrics,_that.currentTags,_that.operation);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String prompt,  List<String> genres,  List<String> moods,  String language,  String vocalStyle,  int durationSeconds,  String? currentTitle,  String? currentLyrics,  List<String> currentTags,  GenerationOperation operation)?  $default,) {final _that = this;
switch (_that) {
case _SongGenerationRequest() when $default != null:
return $default(_that.prompt,_that.genres,_that.moods,_that.language,_that.vocalStyle,_that.durationSeconds,_that.currentTitle,_that.currentLyrics,_that.currentTags,_that.operation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SongGenerationRequest implements SongGenerationRequest {
  const _SongGenerationRequest({required this.prompt, final  List<String> genres = const <String>[], final  List<String> moods = const <String>[], this.language = '', this.vocalStyle = '', this.durationSeconds = 180, this.currentTitle, this.currentLyrics, final  List<String> currentTags = const <String>[], this.operation = GenerationOperation.generate}): _genres = genres,_moods = moods,_currentTags = currentTags;
  factory _SongGenerationRequest.fromJson(Map<String, dynamic> json) => _$SongGenerationRequestFromJson(json);

@override final  String prompt;
 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<String> _moods;
@override@JsonKey() List<String> get moods {
  if (_moods is EqualUnmodifiableListView) return _moods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_moods);
}

@override@JsonKey() final  String language;
@override@JsonKey() final  String vocalStyle;
@override@JsonKey() final  int durationSeconds;
@override final  String? currentTitle;
@override final  String? currentLyrics;
 final  List<String> _currentTags;
@override@JsonKey() List<String> get currentTags {
  if (_currentTags is EqualUnmodifiableListView) return _currentTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_currentTags);
}

@override@JsonKey() final  GenerationOperation operation;

/// Create a copy of SongGenerationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SongGenerationRequestCopyWith<_SongGenerationRequest> get copyWith => __$SongGenerationRequestCopyWithImpl<_SongGenerationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SongGenerationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SongGenerationRequest&&(identical(other.prompt, prompt) || other.prompt == prompt)&&const DeepCollectionEquality().equals(other._genres, _genres)&&const DeepCollectionEquality().equals(other._moods, _moods)&&(identical(other.language, language) || other.language == language)&&(identical(other.vocalStyle, vocalStyle) || other.vocalStyle == vocalStyle)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.currentTitle, currentTitle) || other.currentTitle == currentTitle)&&(identical(other.currentLyrics, currentLyrics) || other.currentLyrics == currentLyrics)&&const DeepCollectionEquality().equals(other._currentTags, _currentTags)&&(identical(other.operation, operation) || other.operation == operation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,prompt,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_moods),language,vocalStyle,durationSeconds,currentTitle,currentLyrics,const DeepCollectionEquality().hash(_currentTags),operation);

@override
String toString() {
  return 'SongGenerationRequest(prompt: $prompt, genres: $genres, moods: $moods, language: $language, vocalStyle: $vocalStyle, durationSeconds: $durationSeconds, currentTitle: $currentTitle, currentLyrics: $currentLyrics, currentTags: $currentTags, operation: $operation)';
}


}

/// @nodoc
abstract mixin class _$SongGenerationRequestCopyWith<$Res> implements $SongGenerationRequestCopyWith<$Res> {
  factory _$SongGenerationRequestCopyWith(_SongGenerationRequest value, $Res Function(_SongGenerationRequest) _then) = __$SongGenerationRequestCopyWithImpl;
@override @useResult
$Res call({
 String prompt, List<String> genres, List<String> moods, String language, String vocalStyle, int durationSeconds, String? currentTitle, String? currentLyrics, List<String> currentTags, GenerationOperation operation
});




}
/// @nodoc
class __$SongGenerationRequestCopyWithImpl<$Res>
    implements _$SongGenerationRequestCopyWith<$Res> {
  __$SongGenerationRequestCopyWithImpl(this._self, this._then);

  final _SongGenerationRequest _self;
  final $Res Function(_SongGenerationRequest) _then;

/// Create a copy of SongGenerationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prompt = null,Object? genres = null,Object? moods = null,Object? language = null,Object? vocalStyle = null,Object? durationSeconds = null,Object? currentTitle = freezed,Object? currentLyrics = freezed,Object? currentTags = null,Object? operation = null,}) {
  return _then(_SongGenerationRequest(
prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,moods: null == moods ? _self._moods : moods // ignore: cast_nullable_to_non_nullable
as List<String>,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,vocalStyle: null == vocalStyle ? _self.vocalStyle : vocalStyle // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,currentTitle: freezed == currentTitle ? _self.currentTitle : currentTitle // ignore: cast_nullable_to_non_nullable
as String?,currentLyrics: freezed == currentLyrics ? _self.currentLyrics : currentLyrics // ignore: cast_nullable_to_non_nullable
as String?,currentTags: null == currentTags ? _self._currentTags : currentTags // ignore: cast_nullable_to_non_nullable
as List<String>,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as GenerationOperation,
  ));
}


}


/// @nodoc
mixin _$SongGenerationResult {

 String get title; String get lyrics; List<String> get tags;@JsonKey(name: 'tag_explanations') Map<String, String> get tagExplanations;@JsonKey(name: 'tag_recommendations') List<TagRecommendation> get tagRecommendations;@JsonKey(name: 'music_prompt') String get musicPrompt; String get genre; String get mood; String get language;@JsonKey(name: 'vocal_style') String get vocalStyle;@JsonKey(name: 'duration_seconds') int get durationSeconds;
/// Create a copy of SongGenerationResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongGenerationResultCopyWith<SongGenerationResult> get copyWith => _$SongGenerationResultCopyWithImpl<SongGenerationResult>(this as SongGenerationResult, _$identity);

  /// Serializes this SongGenerationResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SongGenerationResult&&(identical(other.title, title) || other.title == title)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.tagExplanations, tagExplanations)&&const DeepCollectionEquality().equals(other.tagRecommendations, tagRecommendations)&&(identical(other.musicPrompt, musicPrompt) || other.musicPrompt == musicPrompt)&&(identical(other.genre, genre) || other.genre == genre)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.language, language) || other.language == language)&&(identical(other.vocalStyle, vocalStyle) || other.vocalStyle == vocalStyle)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,lyrics,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(tagExplanations),const DeepCollectionEquality().hash(tagRecommendations),musicPrompt,genre,mood,language,vocalStyle,durationSeconds);

@override
String toString() {
  return 'SongGenerationResult(title: $title, lyrics: $lyrics, tags: $tags, tagExplanations: $tagExplanations, tagRecommendations: $tagRecommendations, musicPrompt: $musicPrompt, genre: $genre, mood: $mood, language: $language, vocalStyle: $vocalStyle, durationSeconds: $durationSeconds)';
}


}

/// @nodoc
abstract mixin class $SongGenerationResultCopyWith<$Res>  {
  factory $SongGenerationResultCopyWith(SongGenerationResult value, $Res Function(SongGenerationResult) _then) = _$SongGenerationResultCopyWithImpl;
@useResult
$Res call({
 String title, String lyrics, List<String> tags,@JsonKey(name: 'tag_explanations') Map<String, String> tagExplanations,@JsonKey(name: 'tag_recommendations') List<TagRecommendation> tagRecommendations,@JsonKey(name: 'music_prompt') String musicPrompt, String genre, String mood, String language,@JsonKey(name: 'vocal_style') String vocalStyle,@JsonKey(name: 'duration_seconds') int durationSeconds
});




}
/// @nodoc
class _$SongGenerationResultCopyWithImpl<$Res>
    implements $SongGenerationResultCopyWith<$Res> {
  _$SongGenerationResultCopyWithImpl(this._self, this._then);

  final SongGenerationResult _self;
  final $Res Function(SongGenerationResult) _then;

/// Create a copy of SongGenerationResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? lyrics = null,Object? tags = null,Object? tagExplanations = null,Object? tagRecommendations = null,Object? musicPrompt = null,Object? genre = null,Object? mood = null,Object? language = null,Object? vocalStyle = null,Object? durationSeconds = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,tagExplanations: null == tagExplanations ? _self.tagExplanations : tagExplanations // ignore: cast_nullable_to_non_nullable
as Map<String, String>,tagRecommendations: null == tagRecommendations ? _self.tagRecommendations : tagRecommendations // ignore: cast_nullable_to_non_nullable
as List<TagRecommendation>,musicPrompt: null == musicPrompt ? _self.musicPrompt : musicPrompt // ignore: cast_nullable_to_non_nullable
as String,genre: null == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,vocalStyle: null == vocalStyle ? _self.vocalStyle : vocalStyle // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SongGenerationResult].
extension SongGenerationResultPatterns on SongGenerationResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SongGenerationResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SongGenerationResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SongGenerationResult value)  $default,){
final _that = this;
switch (_that) {
case _SongGenerationResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SongGenerationResult value)?  $default,){
final _that = this;
switch (_that) {
case _SongGenerationResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String lyrics,  List<String> tags, @JsonKey(name: 'tag_explanations')  Map<String, String> tagExplanations, @JsonKey(name: 'tag_recommendations')  List<TagRecommendation> tagRecommendations, @JsonKey(name: 'music_prompt')  String musicPrompt,  String genre,  String mood,  String language, @JsonKey(name: 'vocal_style')  String vocalStyle, @JsonKey(name: 'duration_seconds')  int durationSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SongGenerationResult() when $default != null:
return $default(_that.title,_that.lyrics,_that.tags,_that.tagExplanations,_that.tagRecommendations,_that.musicPrompt,_that.genre,_that.mood,_that.language,_that.vocalStyle,_that.durationSeconds);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String lyrics,  List<String> tags, @JsonKey(name: 'tag_explanations')  Map<String, String> tagExplanations, @JsonKey(name: 'tag_recommendations')  List<TagRecommendation> tagRecommendations, @JsonKey(name: 'music_prompt')  String musicPrompt,  String genre,  String mood,  String language, @JsonKey(name: 'vocal_style')  String vocalStyle, @JsonKey(name: 'duration_seconds')  int durationSeconds)  $default,) {final _that = this;
switch (_that) {
case _SongGenerationResult():
return $default(_that.title,_that.lyrics,_that.tags,_that.tagExplanations,_that.tagRecommendations,_that.musicPrompt,_that.genre,_that.mood,_that.language,_that.vocalStyle,_that.durationSeconds);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String lyrics,  List<String> tags, @JsonKey(name: 'tag_explanations')  Map<String, String> tagExplanations, @JsonKey(name: 'tag_recommendations')  List<TagRecommendation> tagRecommendations, @JsonKey(name: 'music_prompt')  String musicPrompt,  String genre,  String mood,  String language, @JsonKey(name: 'vocal_style')  String vocalStyle, @JsonKey(name: 'duration_seconds')  int durationSeconds)?  $default,) {final _that = this;
switch (_that) {
case _SongGenerationResult() when $default != null:
return $default(_that.title,_that.lyrics,_that.tags,_that.tagExplanations,_that.tagRecommendations,_that.musicPrompt,_that.genre,_that.mood,_that.language,_that.vocalStyle,_that.durationSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SongGenerationResult implements SongGenerationResult {
  const _SongGenerationResult({required this.title, required this.lyrics, final  List<String> tags = const <String>[], @JsonKey(name: 'tag_explanations') final  Map<String, String> tagExplanations = const <String, String>{}, @JsonKey(name: 'tag_recommendations') final  List<TagRecommendation> tagRecommendations = const <TagRecommendation>[], @JsonKey(name: 'music_prompt') required this.musicPrompt, this.genre = '', this.mood = '', this.language = '', @JsonKey(name: 'vocal_style') this.vocalStyle = '', @JsonKey(name: 'duration_seconds') this.durationSeconds = 180}): _tags = tags,_tagExplanations = tagExplanations,_tagRecommendations = tagRecommendations;
  factory _SongGenerationResult.fromJson(Map<String, dynamic> json) => _$SongGenerationResultFromJson(json);

@override final  String title;
@override final  String lyrics;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  Map<String, String> _tagExplanations;
@override@JsonKey(name: 'tag_explanations') Map<String, String> get tagExplanations {
  if (_tagExplanations is EqualUnmodifiableMapView) return _tagExplanations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tagExplanations);
}

 final  List<TagRecommendation> _tagRecommendations;
@override@JsonKey(name: 'tag_recommendations') List<TagRecommendation> get tagRecommendations {
  if (_tagRecommendations is EqualUnmodifiableListView) return _tagRecommendations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagRecommendations);
}

@override@JsonKey(name: 'music_prompt') final  String musicPrompt;
@override@JsonKey() final  String genre;
@override@JsonKey() final  String mood;
@override@JsonKey() final  String language;
@override@JsonKey(name: 'vocal_style') final  String vocalStyle;
@override@JsonKey(name: 'duration_seconds') final  int durationSeconds;

/// Create a copy of SongGenerationResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SongGenerationResultCopyWith<_SongGenerationResult> get copyWith => __$SongGenerationResultCopyWithImpl<_SongGenerationResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SongGenerationResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SongGenerationResult&&(identical(other.title, title) || other.title == title)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._tagExplanations, _tagExplanations)&&const DeepCollectionEquality().equals(other._tagRecommendations, _tagRecommendations)&&(identical(other.musicPrompt, musicPrompt) || other.musicPrompt == musicPrompt)&&(identical(other.genre, genre) || other.genre == genre)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.language, language) || other.language == language)&&(identical(other.vocalStyle, vocalStyle) || other.vocalStyle == vocalStyle)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,lyrics,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_tagExplanations),const DeepCollectionEquality().hash(_tagRecommendations),musicPrompt,genre,mood,language,vocalStyle,durationSeconds);

@override
String toString() {
  return 'SongGenerationResult(title: $title, lyrics: $lyrics, tags: $tags, tagExplanations: $tagExplanations, tagRecommendations: $tagRecommendations, musicPrompt: $musicPrompt, genre: $genre, mood: $mood, language: $language, vocalStyle: $vocalStyle, durationSeconds: $durationSeconds)';
}


}

/// @nodoc
abstract mixin class _$SongGenerationResultCopyWith<$Res> implements $SongGenerationResultCopyWith<$Res> {
  factory _$SongGenerationResultCopyWith(_SongGenerationResult value, $Res Function(_SongGenerationResult) _then) = __$SongGenerationResultCopyWithImpl;
@override @useResult
$Res call({
 String title, String lyrics, List<String> tags,@JsonKey(name: 'tag_explanations') Map<String, String> tagExplanations,@JsonKey(name: 'tag_recommendations') List<TagRecommendation> tagRecommendations,@JsonKey(name: 'music_prompt') String musicPrompt, String genre, String mood, String language,@JsonKey(name: 'vocal_style') String vocalStyle,@JsonKey(name: 'duration_seconds') int durationSeconds
});




}
/// @nodoc
class __$SongGenerationResultCopyWithImpl<$Res>
    implements _$SongGenerationResultCopyWith<$Res> {
  __$SongGenerationResultCopyWithImpl(this._self, this._then);

  final _SongGenerationResult _self;
  final $Res Function(_SongGenerationResult) _then;

/// Create a copy of SongGenerationResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? lyrics = null,Object? tags = null,Object? tagExplanations = null,Object? tagRecommendations = null,Object? musicPrompt = null,Object? genre = null,Object? mood = null,Object? language = null,Object? vocalStyle = null,Object? durationSeconds = null,}) {
  return _then(_SongGenerationResult(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,tagExplanations: null == tagExplanations ? _self._tagExplanations : tagExplanations // ignore: cast_nullable_to_non_nullable
as Map<String, String>,tagRecommendations: null == tagRecommendations ? _self._tagRecommendations : tagRecommendations // ignore: cast_nullable_to_non_nullable
as List<TagRecommendation>,musicPrompt: null == musicPrompt ? _self.musicPrompt : musicPrompt // ignore: cast_nullable_to_non_nullable
as String,genre: null == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,vocalStyle: null == vocalStyle ? _self.vocalStyle : vocalStyle // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LyricsGenerationResult {

 String get title; String get lyrics; List<String> get tags;
/// Create a copy of LyricsGenerationResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LyricsGenerationResultCopyWith<LyricsGenerationResult> get copyWith => _$LyricsGenerationResultCopyWithImpl<LyricsGenerationResult>(this as LyricsGenerationResult, _$identity);

  /// Serializes this LyricsGenerationResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricsGenerationResult&&(identical(other.title, title) || other.title == title)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&const DeepCollectionEquality().equals(other.tags, tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,lyrics,const DeepCollectionEquality().hash(tags));

@override
String toString() {
  return 'LyricsGenerationResult(title: $title, lyrics: $lyrics, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $LyricsGenerationResultCopyWith<$Res>  {
  factory $LyricsGenerationResultCopyWith(LyricsGenerationResult value, $Res Function(LyricsGenerationResult) _then) = _$LyricsGenerationResultCopyWithImpl;
@useResult
$Res call({
 String title, String lyrics, List<String> tags
});




}
/// @nodoc
class _$LyricsGenerationResultCopyWithImpl<$Res>
    implements $LyricsGenerationResultCopyWith<$Res> {
  _$LyricsGenerationResultCopyWithImpl(this._self, this._then);

  final LyricsGenerationResult _self;
  final $Res Function(LyricsGenerationResult) _then;

/// Create a copy of LyricsGenerationResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? lyrics = null,Object? tags = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LyricsGenerationResult].
extension LyricsGenerationResultPatterns on LyricsGenerationResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LyricsGenerationResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LyricsGenerationResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LyricsGenerationResult value)  $default,){
final _that = this;
switch (_that) {
case _LyricsGenerationResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LyricsGenerationResult value)?  $default,){
final _that = this;
switch (_that) {
case _LyricsGenerationResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String lyrics,  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LyricsGenerationResult() when $default != null:
return $default(_that.title,_that.lyrics,_that.tags);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String lyrics,  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _LyricsGenerationResult():
return $default(_that.title,_that.lyrics,_that.tags);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String lyrics,  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _LyricsGenerationResult() when $default != null:
return $default(_that.title,_that.lyrics,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LyricsGenerationResult implements LyricsGenerationResult {
  const _LyricsGenerationResult({required this.title, required this.lyrics, final  List<String> tags = const <String>[]}): _tags = tags;
  factory _LyricsGenerationResult.fromJson(Map<String, dynamic> json) => _$LyricsGenerationResultFromJson(json);

@override final  String title;
@override final  String lyrics;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of LyricsGenerationResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LyricsGenerationResultCopyWith<_LyricsGenerationResult> get copyWith => __$LyricsGenerationResultCopyWithImpl<_LyricsGenerationResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LyricsGenerationResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LyricsGenerationResult&&(identical(other.title, title) || other.title == title)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,lyrics,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'LyricsGenerationResult(title: $title, lyrics: $lyrics, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$LyricsGenerationResultCopyWith<$Res> implements $LyricsGenerationResultCopyWith<$Res> {
  factory _$LyricsGenerationResultCopyWith(_LyricsGenerationResult value, $Res Function(_LyricsGenerationResult) _then) = __$LyricsGenerationResultCopyWithImpl;
@override @useResult
$Res call({
 String title, String lyrics, List<String> tags
});




}
/// @nodoc
class __$LyricsGenerationResultCopyWithImpl<$Res>
    implements _$LyricsGenerationResultCopyWith<$Res> {
  __$LyricsGenerationResultCopyWithImpl(this._self, this._then);

  final _LyricsGenerationResult _self;
  final $Res Function(_LyricsGenerationResult) _then;

/// Create a copy of LyricsGenerationResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? lyrics = null,Object? tags = null,}) {
  return _then(_LyricsGenerationResult(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$WorkflowBinding {

 String get nodeId; String get inputKey;
/// Create a copy of WorkflowBinding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowBindingCopyWith<WorkflowBinding> get copyWith => _$WorkflowBindingCopyWithImpl<WorkflowBinding>(this as WorkflowBinding, _$identity);

  /// Serializes this WorkflowBinding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowBinding&&(identical(other.nodeId, nodeId) || other.nodeId == nodeId)&&(identical(other.inputKey, inputKey) || other.inputKey == inputKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nodeId,inputKey);

@override
String toString() {
  return 'WorkflowBinding(nodeId: $nodeId, inputKey: $inputKey)';
}


}

/// @nodoc
abstract mixin class $WorkflowBindingCopyWith<$Res>  {
  factory $WorkflowBindingCopyWith(WorkflowBinding value, $Res Function(WorkflowBinding) _then) = _$WorkflowBindingCopyWithImpl;
@useResult
$Res call({
 String nodeId, String inputKey
});




}
/// @nodoc
class _$WorkflowBindingCopyWithImpl<$Res>
    implements $WorkflowBindingCopyWith<$Res> {
  _$WorkflowBindingCopyWithImpl(this._self, this._then);

  final WorkflowBinding _self;
  final $Res Function(WorkflowBinding) _then;

/// Create a copy of WorkflowBinding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nodeId = null,Object? inputKey = null,}) {
  return _then(_self.copyWith(
nodeId: null == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String,inputKey: null == inputKey ? _self.inputKey : inputKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkflowBinding].
extension WorkflowBindingPatterns on WorkflowBinding {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkflowBinding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkflowBinding() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkflowBinding value)  $default,){
final _that = this;
switch (_that) {
case _WorkflowBinding():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkflowBinding value)?  $default,){
final _that = this;
switch (_that) {
case _WorkflowBinding() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nodeId,  String inputKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowBinding() when $default != null:
return $default(_that.nodeId,_that.inputKey);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nodeId,  String inputKey)  $default,) {final _that = this;
switch (_that) {
case _WorkflowBinding():
return $default(_that.nodeId,_that.inputKey);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nodeId,  String inputKey)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowBinding() when $default != null:
return $default(_that.nodeId,_that.inputKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkflowBinding implements WorkflowBinding {
  const _WorkflowBinding({required this.nodeId, required this.inputKey});
  factory _WorkflowBinding.fromJson(Map<String, dynamic> json) => _$WorkflowBindingFromJson(json);

@override final  String nodeId;
@override final  String inputKey;

/// Create a copy of WorkflowBinding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowBindingCopyWith<_WorkflowBinding> get copyWith => __$WorkflowBindingCopyWithImpl<_WorkflowBinding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkflowBindingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowBinding&&(identical(other.nodeId, nodeId) || other.nodeId == nodeId)&&(identical(other.inputKey, inputKey) || other.inputKey == inputKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nodeId,inputKey);

@override
String toString() {
  return 'WorkflowBinding(nodeId: $nodeId, inputKey: $inputKey)';
}


}

/// @nodoc
abstract mixin class _$WorkflowBindingCopyWith<$Res> implements $WorkflowBindingCopyWith<$Res> {
  factory _$WorkflowBindingCopyWith(_WorkflowBinding value, $Res Function(_WorkflowBinding) _then) = __$WorkflowBindingCopyWithImpl;
@override @useResult
$Res call({
 String nodeId, String inputKey
});




}
/// @nodoc
class __$WorkflowBindingCopyWithImpl<$Res>
    implements _$WorkflowBindingCopyWith<$Res> {
  __$WorkflowBindingCopyWithImpl(this._self, this._then);

  final _WorkflowBinding _self;
  final $Res Function(_WorkflowBinding) _then;

/// Create a copy of WorkflowBinding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nodeId = null,Object? inputKey = null,}) {
  return _then(_WorkflowBinding(
nodeId: null == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String,inputKey: null == inputKey ? _self.inputKey : inputKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ComfyUIWorkflow {

 String get name; Map<String, dynamic> get graph; Map<String, WorkflowBinding> get bindings; String? get outputNodeId;
/// Create a copy of ComfyUIWorkflow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComfyUIWorkflowCopyWith<ComfyUIWorkflow> get copyWith => _$ComfyUIWorkflowCopyWithImpl<ComfyUIWorkflow>(this as ComfyUIWorkflow, _$identity);

  /// Serializes this ComfyUIWorkflow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComfyUIWorkflow&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.graph, graph)&&const DeepCollectionEquality().equals(other.bindings, bindings)&&(identical(other.outputNodeId, outputNodeId) || other.outputNodeId == outputNodeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(graph),const DeepCollectionEquality().hash(bindings),outputNodeId);

@override
String toString() {
  return 'ComfyUIWorkflow(name: $name, graph: $graph, bindings: $bindings, outputNodeId: $outputNodeId)';
}


}

/// @nodoc
abstract mixin class $ComfyUIWorkflowCopyWith<$Res>  {
  factory $ComfyUIWorkflowCopyWith(ComfyUIWorkflow value, $Res Function(ComfyUIWorkflow) _then) = _$ComfyUIWorkflowCopyWithImpl;
@useResult
$Res call({
 String name, Map<String, dynamic> graph, Map<String, WorkflowBinding> bindings, String? outputNodeId
});




}
/// @nodoc
class _$ComfyUIWorkflowCopyWithImpl<$Res>
    implements $ComfyUIWorkflowCopyWith<$Res> {
  _$ComfyUIWorkflowCopyWithImpl(this._self, this._then);

  final ComfyUIWorkflow _self;
  final $Res Function(ComfyUIWorkflow) _then;

/// Create a copy of ComfyUIWorkflow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? graph = null,Object? bindings = null,Object? outputNodeId = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,graph: null == graph ? _self.graph : graph // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,bindings: null == bindings ? _self.bindings : bindings // ignore: cast_nullable_to_non_nullable
as Map<String, WorkflowBinding>,outputNodeId: freezed == outputNodeId ? _self.outputNodeId : outputNodeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ComfyUIWorkflow].
extension ComfyUIWorkflowPatterns on ComfyUIWorkflow {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComfyUIWorkflow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComfyUIWorkflow() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComfyUIWorkflow value)  $default,){
final _that = this;
switch (_that) {
case _ComfyUIWorkflow():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComfyUIWorkflow value)?  $default,){
final _that = this;
switch (_that) {
case _ComfyUIWorkflow() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  Map<String, dynamic> graph,  Map<String, WorkflowBinding> bindings,  String? outputNodeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComfyUIWorkflow() when $default != null:
return $default(_that.name,_that.graph,_that.bindings,_that.outputNodeId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  Map<String, dynamic> graph,  Map<String, WorkflowBinding> bindings,  String? outputNodeId)  $default,) {final _that = this;
switch (_that) {
case _ComfyUIWorkflow():
return $default(_that.name,_that.graph,_that.bindings,_that.outputNodeId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  Map<String, dynamic> graph,  Map<String, WorkflowBinding> bindings,  String? outputNodeId)?  $default,) {final _that = this;
switch (_that) {
case _ComfyUIWorkflow() when $default != null:
return $default(_that.name,_that.graph,_that.bindings,_that.outputNodeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ComfyUIWorkflow implements ComfyUIWorkflow {
  const _ComfyUIWorkflow({required this.name, required final  Map<String, dynamic> graph, final  Map<String, WorkflowBinding> bindings = const <String, WorkflowBinding>{}, this.outputNodeId}): _graph = graph,_bindings = bindings;
  factory _ComfyUIWorkflow.fromJson(Map<String, dynamic> json) => _$ComfyUIWorkflowFromJson(json);

@override final  String name;
 final  Map<String, dynamic> _graph;
@override Map<String, dynamic> get graph {
  if (_graph is EqualUnmodifiableMapView) return _graph;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_graph);
}

 final  Map<String, WorkflowBinding> _bindings;
@override@JsonKey() Map<String, WorkflowBinding> get bindings {
  if (_bindings is EqualUnmodifiableMapView) return _bindings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_bindings);
}

@override final  String? outputNodeId;

/// Create a copy of ComfyUIWorkflow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComfyUIWorkflowCopyWith<_ComfyUIWorkflow> get copyWith => __$ComfyUIWorkflowCopyWithImpl<_ComfyUIWorkflow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComfyUIWorkflowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComfyUIWorkflow&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._graph, _graph)&&const DeepCollectionEquality().equals(other._bindings, _bindings)&&(identical(other.outputNodeId, outputNodeId) || other.outputNodeId == outputNodeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_graph),const DeepCollectionEquality().hash(_bindings),outputNodeId);

@override
String toString() {
  return 'ComfyUIWorkflow(name: $name, graph: $graph, bindings: $bindings, outputNodeId: $outputNodeId)';
}


}

/// @nodoc
abstract mixin class _$ComfyUIWorkflowCopyWith<$Res> implements $ComfyUIWorkflowCopyWith<$Res> {
  factory _$ComfyUIWorkflowCopyWith(_ComfyUIWorkflow value, $Res Function(_ComfyUIWorkflow) _then) = __$ComfyUIWorkflowCopyWithImpl;
@override @useResult
$Res call({
 String name, Map<String, dynamic> graph, Map<String, WorkflowBinding> bindings, String? outputNodeId
});




}
/// @nodoc
class __$ComfyUIWorkflowCopyWithImpl<$Res>
    implements _$ComfyUIWorkflowCopyWith<$Res> {
  __$ComfyUIWorkflowCopyWithImpl(this._self, this._then);

  final _ComfyUIWorkflow _self;
  final $Res Function(_ComfyUIWorkflow) _then;

/// Create a copy of ComfyUIWorkflow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? graph = null,Object? bindings = null,Object? outputNodeId = freezed,}) {
  return _then(_ComfyUIWorkflow(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,graph: null == graph ? _self._graph : graph // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,bindings: null == bindings ? _self._bindings : bindings // ignore: cast_nullable_to_non_nullable
as Map<String, WorkflowBinding>,outputNodeId: freezed == outputNodeId ? _self.outputNodeId : outputNodeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AppSettings {

 String get lmStudioUrl; String get lmStudioModel; String get comfyUiUrl; String get workflowName; String get workflowJson; String get titleNodeId; String get titleInputKey; String get lyricsNodeId; String get lyricsInputKey; String get tagsNodeId; String get tagsInputKey; String get promptNodeId; String get promptInputKey; String get durationNodeId; String get durationInputKey; String get secondaryDurationNodeId; String get secondaryDurationInputKey; String get outputNodeId; AppThemeMode get themeMode; String get defaultLanguage; String get defaultGenre; int get defaultDuration; bool get enableVoiceInput; bool get autoSaveGenerations; bool get autoplayEnabled;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  /// Serializes this AppSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.lmStudioUrl, lmStudioUrl) || other.lmStudioUrl == lmStudioUrl)&&(identical(other.lmStudioModel, lmStudioModel) || other.lmStudioModel == lmStudioModel)&&(identical(other.comfyUiUrl, comfyUiUrl) || other.comfyUiUrl == comfyUiUrl)&&(identical(other.workflowName, workflowName) || other.workflowName == workflowName)&&(identical(other.workflowJson, workflowJson) || other.workflowJson == workflowJson)&&(identical(other.titleNodeId, titleNodeId) || other.titleNodeId == titleNodeId)&&(identical(other.titleInputKey, titleInputKey) || other.titleInputKey == titleInputKey)&&(identical(other.lyricsNodeId, lyricsNodeId) || other.lyricsNodeId == lyricsNodeId)&&(identical(other.lyricsInputKey, lyricsInputKey) || other.lyricsInputKey == lyricsInputKey)&&(identical(other.tagsNodeId, tagsNodeId) || other.tagsNodeId == tagsNodeId)&&(identical(other.tagsInputKey, tagsInputKey) || other.tagsInputKey == tagsInputKey)&&(identical(other.promptNodeId, promptNodeId) || other.promptNodeId == promptNodeId)&&(identical(other.promptInputKey, promptInputKey) || other.promptInputKey == promptInputKey)&&(identical(other.durationNodeId, durationNodeId) || other.durationNodeId == durationNodeId)&&(identical(other.durationInputKey, durationInputKey) || other.durationInputKey == durationInputKey)&&(identical(other.secondaryDurationNodeId, secondaryDurationNodeId) || other.secondaryDurationNodeId == secondaryDurationNodeId)&&(identical(other.secondaryDurationInputKey, secondaryDurationInputKey) || other.secondaryDurationInputKey == secondaryDurationInputKey)&&(identical(other.outputNodeId, outputNodeId) || other.outputNodeId == outputNodeId)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.defaultLanguage, defaultLanguage) || other.defaultLanguage == defaultLanguage)&&(identical(other.defaultGenre, defaultGenre) || other.defaultGenre == defaultGenre)&&(identical(other.defaultDuration, defaultDuration) || other.defaultDuration == defaultDuration)&&(identical(other.enableVoiceInput, enableVoiceInput) || other.enableVoiceInput == enableVoiceInput)&&(identical(other.autoSaveGenerations, autoSaveGenerations) || other.autoSaveGenerations == autoSaveGenerations)&&(identical(other.autoplayEnabled, autoplayEnabled) || other.autoplayEnabled == autoplayEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,lmStudioUrl,lmStudioModel,comfyUiUrl,workflowName,workflowJson,titleNodeId,titleInputKey,lyricsNodeId,lyricsInputKey,tagsNodeId,tagsInputKey,promptNodeId,promptInputKey,durationNodeId,durationInputKey,secondaryDurationNodeId,secondaryDurationInputKey,outputNodeId,themeMode,defaultLanguage,defaultGenre,defaultDuration,enableVoiceInput,autoSaveGenerations,autoplayEnabled]);

@override
String toString() {
  return 'AppSettings(lmStudioUrl: $lmStudioUrl, lmStudioModel: $lmStudioModel, comfyUiUrl: $comfyUiUrl, workflowName: $workflowName, workflowJson: $workflowJson, titleNodeId: $titleNodeId, titleInputKey: $titleInputKey, lyricsNodeId: $lyricsNodeId, lyricsInputKey: $lyricsInputKey, tagsNodeId: $tagsNodeId, tagsInputKey: $tagsInputKey, promptNodeId: $promptNodeId, promptInputKey: $promptInputKey, durationNodeId: $durationNodeId, durationInputKey: $durationInputKey, secondaryDurationNodeId: $secondaryDurationNodeId, secondaryDurationInputKey: $secondaryDurationInputKey, outputNodeId: $outputNodeId, themeMode: $themeMode, defaultLanguage: $defaultLanguage, defaultGenre: $defaultGenre, defaultDuration: $defaultDuration, enableVoiceInput: $enableVoiceInput, autoSaveGenerations: $autoSaveGenerations, autoplayEnabled: $autoplayEnabled)';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 String lmStudioUrl, String lmStudioModel, String comfyUiUrl, String workflowName, String workflowJson, String titleNodeId, String titleInputKey, String lyricsNodeId, String lyricsInputKey, String tagsNodeId, String tagsInputKey, String promptNodeId, String promptInputKey, String durationNodeId, String durationInputKey, String secondaryDurationNodeId, String secondaryDurationInputKey, String outputNodeId, AppThemeMode themeMode, String defaultLanguage, String defaultGenre, int defaultDuration, bool enableVoiceInput, bool autoSaveGenerations, bool autoplayEnabled
});




}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lmStudioUrl = null,Object? lmStudioModel = null,Object? comfyUiUrl = null,Object? workflowName = null,Object? workflowJson = null,Object? titleNodeId = null,Object? titleInputKey = null,Object? lyricsNodeId = null,Object? lyricsInputKey = null,Object? tagsNodeId = null,Object? tagsInputKey = null,Object? promptNodeId = null,Object? promptInputKey = null,Object? durationNodeId = null,Object? durationInputKey = null,Object? secondaryDurationNodeId = null,Object? secondaryDurationInputKey = null,Object? outputNodeId = null,Object? themeMode = null,Object? defaultLanguage = null,Object? defaultGenre = null,Object? defaultDuration = null,Object? enableVoiceInput = null,Object? autoSaveGenerations = null,Object? autoplayEnabled = null,}) {
  return _then(_self.copyWith(
lmStudioUrl: null == lmStudioUrl ? _self.lmStudioUrl : lmStudioUrl // ignore: cast_nullable_to_non_nullable
as String,lmStudioModel: null == lmStudioModel ? _self.lmStudioModel : lmStudioModel // ignore: cast_nullable_to_non_nullable
as String,comfyUiUrl: null == comfyUiUrl ? _self.comfyUiUrl : comfyUiUrl // ignore: cast_nullable_to_non_nullable
as String,workflowName: null == workflowName ? _self.workflowName : workflowName // ignore: cast_nullable_to_non_nullable
as String,workflowJson: null == workflowJson ? _self.workflowJson : workflowJson // ignore: cast_nullable_to_non_nullable
as String,titleNodeId: null == titleNodeId ? _self.titleNodeId : titleNodeId // ignore: cast_nullable_to_non_nullable
as String,titleInputKey: null == titleInputKey ? _self.titleInputKey : titleInputKey // ignore: cast_nullable_to_non_nullable
as String,lyricsNodeId: null == lyricsNodeId ? _self.lyricsNodeId : lyricsNodeId // ignore: cast_nullable_to_non_nullable
as String,lyricsInputKey: null == lyricsInputKey ? _self.lyricsInputKey : lyricsInputKey // ignore: cast_nullable_to_non_nullable
as String,tagsNodeId: null == tagsNodeId ? _self.tagsNodeId : tagsNodeId // ignore: cast_nullable_to_non_nullable
as String,tagsInputKey: null == tagsInputKey ? _self.tagsInputKey : tagsInputKey // ignore: cast_nullable_to_non_nullable
as String,promptNodeId: null == promptNodeId ? _self.promptNodeId : promptNodeId // ignore: cast_nullable_to_non_nullable
as String,promptInputKey: null == promptInputKey ? _self.promptInputKey : promptInputKey // ignore: cast_nullable_to_non_nullable
as String,durationNodeId: null == durationNodeId ? _self.durationNodeId : durationNodeId // ignore: cast_nullable_to_non_nullable
as String,durationInputKey: null == durationInputKey ? _self.durationInputKey : durationInputKey // ignore: cast_nullable_to_non_nullable
as String,secondaryDurationNodeId: null == secondaryDurationNodeId ? _self.secondaryDurationNodeId : secondaryDurationNodeId // ignore: cast_nullable_to_non_nullable
as String,secondaryDurationInputKey: null == secondaryDurationInputKey ? _self.secondaryDurationInputKey : secondaryDurationInputKey // ignore: cast_nullable_to_non_nullable
as String,outputNodeId: null == outputNodeId ? _self.outputNodeId : outputNodeId // ignore: cast_nullable_to_non_nullable
as String,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,defaultLanguage: null == defaultLanguage ? _self.defaultLanguage : defaultLanguage // ignore: cast_nullable_to_non_nullable
as String,defaultGenre: null == defaultGenre ? _self.defaultGenre : defaultGenre // ignore: cast_nullable_to_non_nullable
as String,defaultDuration: null == defaultDuration ? _self.defaultDuration : defaultDuration // ignore: cast_nullable_to_non_nullable
as int,enableVoiceInput: null == enableVoiceInput ? _self.enableVoiceInput : enableVoiceInput // ignore: cast_nullable_to_non_nullable
as bool,autoSaveGenerations: null == autoSaveGenerations ? _self.autoSaveGenerations : autoSaveGenerations // ignore: cast_nullable_to_non_nullable
as bool,autoplayEnabled: null == autoplayEnabled ? _self.autoplayEnabled : autoplayEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lmStudioUrl,  String lmStudioModel,  String comfyUiUrl,  String workflowName,  String workflowJson,  String titleNodeId,  String titleInputKey,  String lyricsNodeId,  String lyricsInputKey,  String tagsNodeId,  String tagsInputKey,  String promptNodeId,  String promptInputKey,  String durationNodeId,  String durationInputKey,  String secondaryDurationNodeId,  String secondaryDurationInputKey,  String outputNodeId,  AppThemeMode themeMode,  String defaultLanguage,  String defaultGenre,  int defaultDuration,  bool enableVoiceInput,  bool autoSaveGenerations,  bool autoplayEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.lmStudioUrl,_that.lmStudioModel,_that.comfyUiUrl,_that.workflowName,_that.workflowJson,_that.titleNodeId,_that.titleInputKey,_that.lyricsNodeId,_that.lyricsInputKey,_that.tagsNodeId,_that.tagsInputKey,_that.promptNodeId,_that.promptInputKey,_that.durationNodeId,_that.durationInputKey,_that.secondaryDurationNodeId,_that.secondaryDurationInputKey,_that.outputNodeId,_that.themeMode,_that.defaultLanguage,_that.defaultGenre,_that.defaultDuration,_that.enableVoiceInput,_that.autoSaveGenerations,_that.autoplayEnabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lmStudioUrl,  String lmStudioModel,  String comfyUiUrl,  String workflowName,  String workflowJson,  String titleNodeId,  String titleInputKey,  String lyricsNodeId,  String lyricsInputKey,  String tagsNodeId,  String tagsInputKey,  String promptNodeId,  String promptInputKey,  String durationNodeId,  String durationInputKey,  String secondaryDurationNodeId,  String secondaryDurationInputKey,  String outputNodeId,  AppThemeMode themeMode,  String defaultLanguage,  String defaultGenre,  int defaultDuration,  bool enableVoiceInput,  bool autoSaveGenerations,  bool autoplayEnabled)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.lmStudioUrl,_that.lmStudioModel,_that.comfyUiUrl,_that.workflowName,_that.workflowJson,_that.titleNodeId,_that.titleInputKey,_that.lyricsNodeId,_that.lyricsInputKey,_that.tagsNodeId,_that.tagsInputKey,_that.promptNodeId,_that.promptInputKey,_that.durationNodeId,_that.durationInputKey,_that.secondaryDurationNodeId,_that.secondaryDurationInputKey,_that.outputNodeId,_that.themeMode,_that.defaultLanguage,_that.defaultGenre,_that.defaultDuration,_that.enableVoiceInput,_that.autoSaveGenerations,_that.autoplayEnabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lmStudioUrl,  String lmStudioModel,  String comfyUiUrl,  String workflowName,  String workflowJson,  String titleNodeId,  String titleInputKey,  String lyricsNodeId,  String lyricsInputKey,  String tagsNodeId,  String tagsInputKey,  String promptNodeId,  String promptInputKey,  String durationNodeId,  String durationInputKey,  String secondaryDurationNodeId,  String secondaryDurationInputKey,  String outputNodeId,  AppThemeMode themeMode,  String defaultLanguage,  String defaultGenre,  int defaultDuration,  bool enableVoiceInput,  bool autoSaveGenerations,  bool autoplayEnabled)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.lmStudioUrl,_that.lmStudioModel,_that.comfyUiUrl,_that.workflowName,_that.workflowJson,_that.titleNodeId,_that.titleInputKey,_that.lyricsNodeId,_that.lyricsInputKey,_that.tagsNodeId,_that.tagsInputKey,_that.promptNodeId,_that.promptInputKey,_that.durationNodeId,_that.durationInputKey,_that.secondaryDurationNodeId,_that.secondaryDurationInputKey,_that.outputNodeId,_that.themeMode,_that.defaultLanguage,_that.defaultGenre,_that.defaultDuration,_that.enableVoiceInput,_that.autoSaveGenerations,_that.autoplayEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettings implements AppSettings {
  const _AppSettings({this.lmStudioUrl = '', this.lmStudioModel = 'gemma-4-12b-qat', this.comfyUiUrl = '', this.workflowName = 'Ace-Step 1.5 Turbo', this.workflowJson = '', this.titleNodeId = '', this.titleInputKey = 'filename_prefix', this.lyricsNodeId = '', this.lyricsInputKey = 'lyrics', this.tagsNodeId = '', this.tagsInputKey = 'tags', this.promptNodeId = '', this.promptInputKey = 'text', this.durationNodeId = '', this.durationInputKey = 'duration', this.secondaryDurationNodeId = '', this.secondaryDurationInputKey = 'seconds', this.outputNodeId = '', this.themeMode = AppThemeMode.dark, this.defaultLanguage = 'Tagalog-English', this.defaultGenre = 'Modern R&B', this.defaultDuration = 180, this.enableVoiceInput = true, this.autoSaveGenerations = true, this.autoplayEnabled = true});
  factory _AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);

@override@JsonKey() final  String lmStudioUrl;
@override@JsonKey() final  String lmStudioModel;
@override@JsonKey() final  String comfyUiUrl;
@override@JsonKey() final  String workflowName;
@override@JsonKey() final  String workflowJson;
@override@JsonKey() final  String titleNodeId;
@override@JsonKey() final  String titleInputKey;
@override@JsonKey() final  String lyricsNodeId;
@override@JsonKey() final  String lyricsInputKey;
@override@JsonKey() final  String tagsNodeId;
@override@JsonKey() final  String tagsInputKey;
@override@JsonKey() final  String promptNodeId;
@override@JsonKey() final  String promptInputKey;
@override@JsonKey() final  String durationNodeId;
@override@JsonKey() final  String durationInputKey;
@override@JsonKey() final  String secondaryDurationNodeId;
@override@JsonKey() final  String secondaryDurationInputKey;
@override@JsonKey() final  String outputNodeId;
@override@JsonKey() final  AppThemeMode themeMode;
@override@JsonKey() final  String defaultLanguage;
@override@JsonKey() final  String defaultGenre;
@override@JsonKey() final  int defaultDuration;
@override@JsonKey() final  bool enableVoiceInput;
@override@JsonKey() final  bool autoSaveGenerations;
@override@JsonKey() final  bool autoplayEnabled;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.lmStudioUrl, lmStudioUrl) || other.lmStudioUrl == lmStudioUrl)&&(identical(other.lmStudioModel, lmStudioModel) || other.lmStudioModel == lmStudioModel)&&(identical(other.comfyUiUrl, comfyUiUrl) || other.comfyUiUrl == comfyUiUrl)&&(identical(other.workflowName, workflowName) || other.workflowName == workflowName)&&(identical(other.workflowJson, workflowJson) || other.workflowJson == workflowJson)&&(identical(other.titleNodeId, titleNodeId) || other.titleNodeId == titleNodeId)&&(identical(other.titleInputKey, titleInputKey) || other.titleInputKey == titleInputKey)&&(identical(other.lyricsNodeId, lyricsNodeId) || other.lyricsNodeId == lyricsNodeId)&&(identical(other.lyricsInputKey, lyricsInputKey) || other.lyricsInputKey == lyricsInputKey)&&(identical(other.tagsNodeId, tagsNodeId) || other.tagsNodeId == tagsNodeId)&&(identical(other.tagsInputKey, tagsInputKey) || other.tagsInputKey == tagsInputKey)&&(identical(other.promptNodeId, promptNodeId) || other.promptNodeId == promptNodeId)&&(identical(other.promptInputKey, promptInputKey) || other.promptInputKey == promptInputKey)&&(identical(other.durationNodeId, durationNodeId) || other.durationNodeId == durationNodeId)&&(identical(other.durationInputKey, durationInputKey) || other.durationInputKey == durationInputKey)&&(identical(other.secondaryDurationNodeId, secondaryDurationNodeId) || other.secondaryDurationNodeId == secondaryDurationNodeId)&&(identical(other.secondaryDurationInputKey, secondaryDurationInputKey) || other.secondaryDurationInputKey == secondaryDurationInputKey)&&(identical(other.outputNodeId, outputNodeId) || other.outputNodeId == outputNodeId)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.defaultLanguage, defaultLanguage) || other.defaultLanguage == defaultLanguage)&&(identical(other.defaultGenre, defaultGenre) || other.defaultGenre == defaultGenre)&&(identical(other.defaultDuration, defaultDuration) || other.defaultDuration == defaultDuration)&&(identical(other.enableVoiceInput, enableVoiceInput) || other.enableVoiceInput == enableVoiceInput)&&(identical(other.autoSaveGenerations, autoSaveGenerations) || other.autoSaveGenerations == autoSaveGenerations)&&(identical(other.autoplayEnabled, autoplayEnabled) || other.autoplayEnabled == autoplayEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,lmStudioUrl,lmStudioModel,comfyUiUrl,workflowName,workflowJson,titleNodeId,titleInputKey,lyricsNodeId,lyricsInputKey,tagsNodeId,tagsInputKey,promptNodeId,promptInputKey,durationNodeId,durationInputKey,secondaryDurationNodeId,secondaryDurationInputKey,outputNodeId,themeMode,defaultLanguage,defaultGenre,defaultDuration,enableVoiceInput,autoSaveGenerations,autoplayEnabled]);

@override
String toString() {
  return 'AppSettings(lmStudioUrl: $lmStudioUrl, lmStudioModel: $lmStudioModel, comfyUiUrl: $comfyUiUrl, workflowName: $workflowName, workflowJson: $workflowJson, titleNodeId: $titleNodeId, titleInputKey: $titleInputKey, lyricsNodeId: $lyricsNodeId, lyricsInputKey: $lyricsInputKey, tagsNodeId: $tagsNodeId, tagsInputKey: $tagsInputKey, promptNodeId: $promptNodeId, promptInputKey: $promptInputKey, durationNodeId: $durationNodeId, durationInputKey: $durationInputKey, secondaryDurationNodeId: $secondaryDurationNodeId, secondaryDurationInputKey: $secondaryDurationInputKey, outputNodeId: $outputNodeId, themeMode: $themeMode, defaultLanguage: $defaultLanguage, defaultGenre: $defaultGenre, defaultDuration: $defaultDuration, enableVoiceInput: $enableVoiceInput, autoSaveGenerations: $autoSaveGenerations, autoplayEnabled: $autoplayEnabled)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 String lmStudioUrl, String lmStudioModel, String comfyUiUrl, String workflowName, String workflowJson, String titleNodeId, String titleInputKey, String lyricsNodeId, String lyricsInputKey, String tagsNodeId, String tagsInputKey, String promptNodeId, String promptInputKey, String durationNodeId, String durationInputKey, String secondaryDurationNodeId, String secondaryDurationInputKey, String outputNodeId, AppThemeMode themeMode, String defaultLanguage, String defaultGenre, int defaultDuration, bool enableVoiceInput, bool autoSaveGenerations, bool autoplayEnabled
});




}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lmStudioUrl = null,Object? lmStudioModel = null,Object? comfyUiUrl = null,Object? workflowName = null,Object? workflowJson = null,Object? titleNodeId = null,Object? titleInputKey = null,Object? lyricsNodeId = null,Object? lyricsInputKey = null,Object? tagsNodeId = null,Object? tagsInputKey = null,Object? promptNodeId = null,Object? promptInputKey = null,Object? durationNodeId = null,Object? durationInputKey = null,Object? secondaryDurationNodeId = null,Object? secondaryDurationInputKey = null,Object? outputNodeId = null,Object? themeMode = null,Object? defaultLanguage = null,Object? defaultGenre = null,Object? defaultDuration = null,Object? enableVoiceInput = null,Object? autoSaveGenerations = null,Object? autoplayEnabled = null,}) {
  return _then(_AppSettings(
lmStudioUrl: null == lmStudioUrl ? _self.lmStudioUrl : lmStudioUrl // ignore: cast_nullable_to_non_nullable
as String,lmStudioModel: null == lmStudioModel ? _self.lmStudioModel : lmStudioModel // ignore: cast_nullable_to_non_nullable
as String,comfyUiUrl: null == comfyUiUrl ? _self.comfyUiUrl : comfyUiUrl // ignore: cast_nullable_to_non_nullable
as String,workflowName: null == workflowName ? _self.workflowName : workflowName // ignore: cast_nullable_to_non_nullable
as String,workflowJson: null == workflowJson ? _self.workflowJson : workflowJson // ignore: cast_nullable_to_non_nullable
as String,titleNodeId: null == titleNodeId ? _self.titleNodeId : titleNodeId // ignore: cast_nullable_to_non_nullable
as String,titleInputKey: null == titleInputKey ? _self.titleInputKey : titleInputKey // ignore: cast_nullable_to_non_nullable
as String,lyricsNodeId: null == lyricsNodeId ? _self.lyricsNodeId : lyricsNodeId // ignore: cast_nullable_to_non_nullable
as String,lyricsInputKey: null == lyricsInputKey ? _self.lyricsInputKey : lyricsInputKey // ignore: cast_nullable_to_non_nullable
as String,tagsNodeId: null == tagsNodeId ? _self.tagsNodeId : tagsNodeId // ignore: cast_nullable_to_non_nullable
as String,tagsInputKey: null == tagsInputKey ? _self.tagsInputKey : tagsInputKey // ignore: cast_nullable_to_non_nullable
as String,promptNodeId: null == promptNodeId ? _self.promptNodeId : promptNodeId // ignore: cast_nullable_to_non_nullable
as String,promptInputKey: null == promptInputKey ? _self.promptInputKey : promptInputKey // ignore: cast_nullable_to_non_nullable
as String,durationNodeId: null == durationNodeId ? _self.durationNodeId : durationNodeId // ignore: cast_nullable_to_non_nullable
as String,durationInputKey: null == durationInputKey ? _self.durationInputKey : durationInputKey // ignore: cast_nullable_to_non_nullable
as String,secondaryDurationNodeId: null == secondaryDurationNodeId ? _self.secondaryDurationNodeId : secondaryDurationNodeId // ignore: cast_nullable_to_non_nullable
as String,secondaryDurationInputKey: null == secondaryDurationInputKey ? _self.secondaryDurationInputKey : secondaryDurationInputKey // ignore: cast_nullable_to_non_nullable
as String,outputNodeId: null == outputNodeId ? _self.outputNodeId : outputNodeId // ignore: cast_nullable_to_non_nullable
as String,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,defaultLanguage: null == defaultLanguage ? _self.defaultLanguage : defaultLanguage // ignore: cast_nullable_to_non_nullable
as String,defaultGenre: null == defaultGenre ? _self.defaultGenre : defaultGenre // ignore: cast_nullable_to_non_nullable
as String,defaultDuration: null == defaultDuration ? _self.defaultDuration : defaultDuration // ignore: cast_nullable_to_non_nullable
as int,enableVoiceInput: null == enableVoiceInput ? _self.enableVoiceInput : enableVoiceInput // ignore: cast_nullable_to_non_nullable
as bool,autoSaveGenerations: null == autoSaveGenerations ? _self.autoSaveGenerations : autoSaveGenerations // ignore: cast_nullable_to_non_nullable
as bool,autoplayEnabled: null == autoplayEnabled ? _self.autoplayEnabled : autoplayEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$GenerationStep {

 GenerationStepKind get kind; GenerationStepStatus get status; String? get message;
/// Create a copy of GenerationStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenerationStepCopyWith<GenerationStep> get copyWith => _$GenerationStepCopyWithImpl<GenerationStep>(this as GenerationStep, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GenerationStep&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,kind,status,message);

@override
String toString() {
  return 'GenerationStep(kind: $kind, status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class $GenerationStepCopyWith<$Res>  {
  factory $GenerationStepCopyWith(GenerationStep value, $Res Function(GenerationStep) _then) = _$GenerationStepCopyWithImpl;
@useResult
$Res call({
 GenerationStepKind kind, GenerationStepStatus status, String? message
});




}
/// @nodoc
class _$GenerationStepCopyWithImpl<$Res>
    implements $GenerationStepCopyWith<$Res> {
  _$GenerationStepCopyWithImpl(this._self, this._then);

  final GenerationStep _self;
  final $Res Function(GenerationStep) _then;

/// Create a copy of GenerationStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? status = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GenerationStepKind,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GenerationStepStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GenerationStep].
extension GenerationStepPatterns on GenerationStep {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GenerationStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenerationStep() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GenerationStep value)  $default,){
final _that = this;
switch (_that) {
case _GenerationStep():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GenerationStep value)?  $default,){
final _that = this;
switch (_that) {
case _GenerationStep() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GenerationStepKind kind,  GenerationStepStatus status,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenerationStep() when $default != null:
return $default(_that.kind,_that.status,_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GenerationStepKind kind,  GenerationStepStatus status,  String? message)  $default,) {final _that = this;
switch (_that) {
case _GenerationStep():
return $default(_that.kind,_that.status,_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GenerationStepKind kind,  GenerationStepStatus status,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _GenerationStep() when $default != null:
return $default(_that.kind,_that.status,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _GenerationStep implements GenerationStep {
  const _GenerationStep({required this.kind, this.status = GenerationStepStatus.pending, this.message});
  

@override final  GenerationStepKind kind;
@override@JsonKey() final  GenerationStepStatus status;
@override final  String? message;

/// Create a copy of GenerationStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenerationStepCopyWith<_GenerationStep> get copyWith => __$GenerationStepCopyWithImpl<_GenerationStep>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenerationStep&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,kind,status,message);

@override
String toString() {
  return 'GenerationStep(kind: $kind, status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class _$GenerationStepCopyWith<$Res> implements $GenerationStepCopyWith<$Res> {
  factory _$GenerationStepCopyWith(_GenerationStep value, $Res Function(_GenerationStep) _then) = __$GenerationStepCopyWithImpl;
@override @useResult
$Res call({
 GenerationStepKind kind, GenerationStepStatus status, String? message
});




}
/// @nodoc
class __$GenerationStepCopyWithImpl<$Res>
    implements _$GenerationStepCopyWith<$Res> {
  __$GenerationStepCopyWithImpl(this._self, this._then);

  final _GenerationStep _self;
  final $Res Function(_GenerationStep) _then;

/// Create a copy of GenerationStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? status = null,Object? message = freezed,}) {
  return _then(_GenerationStep(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GenerationStepKind,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GenerationStepStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ApiConnectionStatus {

 ApiConnectionKind get kind; String? get message; int? get latencyMs;
/// Create a copy of ApiConnectionStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiConnectionStatusCopyWith<ApiConnectionStatus> get copyWith => _$ApiConnectionStatusCopyWithImpl<ApiConnectionStatus>(this as ApiConnectionStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiConnectionStatus&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.message, message) || other.message == message)&&(identical(other.latencyMs, latencyMs) || other.latencyMs == latencyMs));
}


@override
int get hashCode => Object.hash(runtimeType,kind,message,latencyMs);

@override
String toString() {
  return 'ApiConnectionStatus(kind: $kind, message: $message, latencyMs: $latencyMs)';
}


}

/// @nodoc
abstract mixin class $ApiConnectionStatusCopyWith<$Res>  {
  factory $ApiConnectionStatusCopyWith(ApiConnectionStatus value, $Res Function(ApiConnectionStatus) _then) = _$ApiConnectionStatusCopyWithImpl;
@useResult
$Res call({
 ApiConnectionKind kind, String? message, int? latencyMs
});




}
/// @nodoc
class _$ApiConnectionStatusCopyWithImpl<$Res>
    implements $ApiConnectionStatusCopyWith<$Res> {
  _$ApiConnectionStatusCopyWithImpl(this._self, this._then);

  final ApiConnectionStatus _self;
  final $Res Function(ApiConnectionStatus) _then;

/// Create a copy of ApiConnectionStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? message = freezed,Object? latencyMs = freezed,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ApiConnectionKind,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,latencyMs: freezed == latencyMs ? _self.latencyMs : latencyMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiConnectionStatus].
extension ApiConnectionStatusPatterns on ApiConnectionStatus {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiConnectionStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiConnectionStatus() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiConnectionStatus value)  $default,){
final _that = this;
switch (_that) {
case _ApiConnectionStatus():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiConnectionStatus value)?  $default,){
final _that = this;
switch (_that) {
case _ApiConnectionStatus() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiConnectionKind kind,  String? message,  int? latencyMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiConnectionStatus() when $default != null:
return $default(_that.kind,_that.message,_that.latencyMs);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiConnectionKind kind,  String? message,  int? latencyMs)  $default,) {final _that = this;
switch (_that) {
case _ApiConnectionStatus():
return $default(_that.kind,_that.message,_that.latencyMs);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiConnectionKind kind,  String? message,  int? latencyMs)?  $default,) {final _that = this;
switch (_that) {
case _ApiConnectionStatus() when $default != null:
return $default(_that.kind,_that.message,_that.latencyMs);case _:
  return null;

}
}

}

/// @nodoc


class _ApiConnectionStatus implements ApiConnectionStatus {
  const _ApiConnectionStatus({this.kind = ApiConnectionKind.idle, this.message, this.latencyMs});
  

@override@JsonKey() final  ApiConnectionKind kind;
@override final  String? message;
@override final  int? latencyMs;

/// Create a copy of ApiConnectionStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiConnectionStatusCopyWith<_ApiConnectionStatus> get copyWith => __$ApiConnectionStatusCopyWithImpl<_ApiConnectionStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiConnectionStatus&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.message, message) || other.message == message)&&(identical(other.latencyMs, latencyMs) || other.latencyMs == latencyMs));
}


@override
int get hashCode => Object.hash(runtimeType,kind,message,latencyMs);

@override
String toString() {
  return 'ApiConnectionStatus(kind: $kind, message: $message, latencyMs: $latencyMs)';
}


}

/// @nodoc
abstract mixin class _$ApiConnectionStatusCopyWith<$Res> implements $ApiConnectionStatusCopyWith<$Res> {
  factory _$ApiConnectionStatusCopyWith(_ApiConnectionStatus value, $Res Function(_ApiConnectionStatus) _then) = __$ApiConnectionStatusCopyWithImpl;
@override @useResult
$Res call({
 ApiConnectionKind kind, String? message, int? latencyMs
});




}
/// @nodoc
class __$ApiConnectionStatusCopyWithImpl<$Res>
    implements _$ApiConnectionStatusCopyWith<$Res> {
  __$ApiConnectionStatusCopyWithImpl(this._self, this._then);

  final _ApiConnectionStatus _self;
  final $Res Function(_ApiConnectionStatus) _then;

/// Create a copy of ApiConnectionStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? message = freezed,Object? latencyMs = freezed,}) {
  return _then(_ApiConnectionStatus(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ApiConnectionKind,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,latencyMs: freezed == latencyMs ? _self.latencyMs : latencyMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
