import 'package:freezed_annotation/freezed_annotation.dart';


part 'movie.freezed.dart';

part 'movie.g.dart';

@freezed
sealed class Movie with _$Movie {
  const factory Movie({
    required int id,

    required bool? adult,
    @JsonKey(name: 'original_title')
    required String? originalTitle,
    required String? overview,
    @JsonKey(name: 'backdrop_path')
    required String? backdropPath,
    @JsonKey(name: 'release_date')
    required String? releaseDate,
    @JsonKey(name: 'poster_path')
    required String? posterPath,
    @JsonKey(name: 'vote_average')
    required double? voteAverage,
    required String? title,

  }) = _Movie;

  factory Movie.fromJson(Map<String, Object?> json) => _$MovieFromJson(
    json,
  );
}
