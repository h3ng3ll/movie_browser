import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tmdb_api/tmdb_api.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../../model/movie/movie.dart';
import '../../../model/movie_pg_state/movie_pg_state.dart';

part 'movies_page_event.dart';

part 'movies_page_state.dart';

part 'movies_page_bloc.freezed.dart';

class MoviesPageBloc extends Bloc<MoviesPageEvent, MoviesPageState> {
  MoviesPageBloc()
    : super(
        MoviesPageState(
          tmDb: TMDB(
            ApiKeys(
              dotenv.env['MOVIE_DB_KEY']!,
              dotenv.env['MOVIE_DB_ACCESS_KEY']!,
            ),
            logConfig: ConfigLogger(
              showInfoLogs: true,
              showLogs: true,
            ),
          ),
        ),
      ) {
    on<_FetchTrending>(_fetchTrending);
    on<_LoadMore>(
      _loadMore,
      transformer: droppable(),
    );
  }

  List<Movie> _serializeMovies(Map<dynamic, dynamic> res) {
    final movies = List<Movie>.from(
      res['results']
          .map(
            (e) => Movie.fromJson(e),
          )
          .toList(),
    );

    return movies;
  }

  void _fetchTrending(event, emit) async {
    try {
      emit(
        state.copyWith(
          status: MoviesPageStatus.loading,
        ),
      );
      final Map<dynamic, dynamic> res = await state.tmDb.v3.movies.getPopular();

      final moviesPgState = MoviePgState.fromJson(
        res as Map<String, dynamic>,
      );
      // final moviesPgState = MoviePgState(
      //   page: res['page'],
      //   totalPages: res[],
      //   results: _serializeMovies(
      //     res,
      //   ),
      // );

      emit(
        state.copyWith(
          moviesPgState: moviesPgState,
          status: MoviesPageStatus.initial,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: MoviesPageStatus.failed,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  void _loadMore(event, emit) async {
    try {
      if (state.moviesPgState.page >= state.moviesPgState.totalPages) return;
      emit(
        state.copyWith(
          status: MoviesPageStatus.loadingMore,
        ),
      );
      final Map<dynamic, dynamic> res = await state.tmDb.v3.movies.getPopular(
        page: state.moviesPgState.page + 1,
      );

      emit(
        state.copyWith(
          moviesPgState: state.moviesPgState.copyWith(
            results: [
              ...state.moviesPgState.results,
              ..._serializeMovies(res),
            ],
            page: res['page'],
          ),
          status: MoviesPageStatus.initial,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: MoviesPageStatus.failed,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }
}
