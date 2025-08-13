part of 'movie_liked_bloc.dart';

@freezed
class MovieLikedEvent with _$MovieLikedEvent {
  const factory MovieLikedEvent.fetch() = _Fetch;

  const factory MovieLikedEvent.toggle({
    required Movie movie,
  }) = _Toggle;
}
