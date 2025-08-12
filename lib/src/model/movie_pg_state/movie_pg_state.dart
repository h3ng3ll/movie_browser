

import 'package:freezed_annotation/freezed_annotation.dart';

import '../movie/movie.dart';


part 'movie_pg_state.freezed.dart';

part 'movie_pg_state.g.dart';

@freezed
sealed class MoviePgState with _$MoviePgState {
  const factory MoviePgState({

    @Default(1) int page,
    @Default([]) List<Movie> results,
    @JsonKey(name: 'total_pages')
    @Default(1) int totalPages,
  }) = _MoviePgState;

  factory MoviePgState.fromJson(Map<String, Object?> json) => _$MoviePgStateFromJson(
    json,
  );
}
