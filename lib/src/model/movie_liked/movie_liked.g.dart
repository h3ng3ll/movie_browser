// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_liked.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovieLiked _$MovieLikedFromJson(Map<String, dynamic> json) => _MovieLiked(
  movie: Movie.fromJson(json['movie'] as Map<String, dynamic>),
  isLiked: json['isLiked'] as bool? ?? true,
);

Map<String, dynamic> _$MovieLikedToJson(_MovieLiked instance) =>
    <String, dynamic>{'movie': instance.movie, 'isLiked': instance.isLiked};
