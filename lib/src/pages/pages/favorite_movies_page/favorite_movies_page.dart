import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/movie_liked_bloc/movie_liked_bloc.dart';
import '../../../model/movie/movie.dart';
import '../../../model/movie_liked/movie_liked.dart';
import '../../../routes/presentation/error_page.dart';
import '../../../routes/presentation/loading_data_widget.dart';
import 'widgets/movie_liked_builder.dart';

class FavoriteMoviesPage extends StatelessWidget {
  final Function(Movie) onTapMovie;
  final Function(Movie) onTapLikedButton;

  const FavoriteMoviesPage({
    super.key,
    required this.onTapMovie,
    required this.onTapLikedButton,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MovieLikedBloc, MovieLikedState>(
      builder: (context, state) {
        if (state.status == MovieLikedStatus.failed) {
          return ErrorPage(
            message: state.errorMessage,
          );
        } else if (state.status == MovieLikedStatus.loading) {
          return LoadingDataWidget();
        }

        return MovieLikedBuilder(
          movies: state.movieLiked,
          onTap: (MovieLiked movie) => onTapMovie(
            movie.movie,
          ),
          loadMore: () {},
          onTapLikedButton: (Movie movie) => onTapLikedButton(
            movie,
          ),
        );
      },
    );
  }
}
