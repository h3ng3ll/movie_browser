part of 'movie_liked_bloc.dart';

enum MovieLikedStatus {
  initial,
  loading,
  failed,
}

@freezed
sealed class MovieLikedState with _$MovieLikedState {
  const factory MovieLikedState({
    @Default([]) List<MovieLiked> movieLiked,
    @Default(MovieLikedStatus.initial) MovieLikedStatus status,
    @Default('') String errorMessage,
  }) = _MovieLikedState;
}
