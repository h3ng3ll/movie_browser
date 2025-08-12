// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Movie _$MovieFromJson(Map<String, dynamic> json) => _Movie(
  adult: json['adult'] as bool?,
  originalTitle: json['original_title'] as String?,
  overview: json['overview'] as String?,
  backdropPath: json['backdrop_path'] as String?,
  releaseDate: json['release_date'] as String?,
  posterPath: json['poster_path'] as String?,
  voteAverage: (json['vote_average'] as num?)?.toDouble(),
);

Map<String, dynamic> _$MovieToJson(_Movie instance) => <String, dynamic>{
  'adult': instance.adult,
  'original_title': instance.originalTitle,
  'overview': instance.overview,
  'backdrop_path': instance.backdropPath,
  'release_date': instance.releaseDate,
  'poster_path': instance.posterPath,
  'vote_average': instance.voteAverage,
};
