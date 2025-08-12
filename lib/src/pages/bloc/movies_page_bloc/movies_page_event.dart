part of 'movies_page_bloc.dart';

@freezed
class MoviesPageEvent with _$MoviesPageEvent {
  const factory MoviesPageEvent.fetchTrending() = _FetchTrending;
  const factory MoviesPageEvent.loadMore() = _LoadMore;
}
