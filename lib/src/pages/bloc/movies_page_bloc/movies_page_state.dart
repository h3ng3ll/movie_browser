part of 'movies_page_bloc.dart';

enum MoviesPageStatus {
  initial,
  loading,
  loadingMore,
  failed,
}

@freezed
sealed class MoviesPageState with _$MoviesPageState {
  const factory MoviesPageState({
    required TMDB tmDb,
    @Default(MoviePgState()) MoviePgState moviesPgState,
    @Default(MoviesPageStatus.initial) MoviesPageStatus status,
    @Default('') String errorMessage,
  }) = _MoviesPageState;
}
