import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../database/local_database/shared_prefs_database.dart';
import '../../model/movie/movie.dart';
import '../../model/movie_liked/movie_liked.dart';

part 'movie_liked_event.dart';

part 'movie_liked_state.dart';

part 'movie_liked_bloc.freezed.dart';

class MovieLikedBloc extends Bloc<MovieLikedEvent, MovieLikedState> {
  final SharedPrefsDatabase _sharedPrefsDatabase = SharedPrefsDatabase.instance;

  final _likedMoviesKey = 'likedMoviesKey';

  MovieLikedBloc() : super(const MovieLikedState()) {
    on<_Fetch>(_fetch);
    on<_Toggle>(_toggle);
  }

  Future<List<MovieLiked>> _getMovieLiked() async {
    final List<String>? res = await _sharedPrefsDatabase.getValue(
      _likedMoviesKey,
    );

    if (res == null) return [];

    final List<MovieLiked> movieLiked = res
        .map(
          (e) => MovieLiked.fromJson(
            jsonDecode(e),
          ),
        )
        .toList();

    return movieLiked;
  }

  Future<void> _saveMovieLiked(List<MovieLiked> movieLiked) async {
    final List<String> decodedMoviesLiked = movieLiked
        .map(
          (e) => jsonEncode(
            e,
          ),
        )
        .toList();

    await _sharedPrefsDatabase.setValue(
      _likedMoviesKey,
      decodedMoviesLiked,
    );
  }

  void _fetch(event, emit) async {
    try {
      emit(
        state.copyWith(
          status: MovieLikedStatus.loading,
        ),
      );

      final movieLiked = await _getMovieLiked();

      emit(
        state.copyWith(
          movieLiked: movieLiked,
          status: MovieLikedStatus.initial,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: MovieLikedStatus.failed,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  void _toggle(event, emit) async {
    try {
      emit(
        state.copyWith(
          status: MovieLikedStatus.loading,
        ),
      );
      final Movie movie = event.movie;

      final int itemIndex = state.movieLiked.indexWhere(
        (e) => e.movie.id == movie.id,
      );
      final List<MovieLiked> movieLiked = List.from(
        state.movieLiked,
      );
      final bool isLiked = itemIndex != -1;

      if (isLiked) {
        movieLiked.removeAt(itemIndex);
      } else {
        movieLiked.add(
          MovieLiked(
            movie: movie,
          ),
        );
      }

      await _saveMovieLiked(
        movieLiked,
      );

      emit(
        state.copyWith(
          movieLiked: movieLiked,
          status: MovieLikedStatus.initial,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: MovieLikedStatus.failed,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }
}
