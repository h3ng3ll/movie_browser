

import 'package:freezed_annotation/freezed_annotation.dart';

import '../movie/movie.dart';


part 'movie_liked.freezed.dart';

part 'movie_liked.g.dart';

@freezed
sealed class MovieLiked with _$MovieLiked {
  const factory MovieLiked({

   required Movie movie,
    @Default(true) bool isLiked,
  }) = _MovieLiked;

  factory MovieLiked.fromJson(Map<String, Object?> json) => _$MovieLikedFromJson(
    json,
  );
}
