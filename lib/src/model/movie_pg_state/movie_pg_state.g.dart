// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_pg_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MoviePgState _$MoviePgStateFromJson(Map<String, dynamic> json) =>
    _MoviePgState(
      page: (json['page'] as num?)?.toInt() ?? 1,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => Movie.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      totalPages: (json['total_pages'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$MoviePgStateToJson(_MoviePgState instance) =>
    <String, dynamic>{
      'page': instance.page,
      'results': instance.results,
      'total_pages': instance.totalPages,
    };
