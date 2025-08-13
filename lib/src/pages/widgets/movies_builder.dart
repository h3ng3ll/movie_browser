import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/movie_liked_bloc/movie_liked_bloc.dart';
import '../../model/movie/movie.dart';
import 'build_movie_item.dart';

class MoviesBuilder extends StatefulWidget {
  final List<Movie> movies;
  final Function(Movie) onTap;
  final VoidCallback loadMore;
  final Function(Movie movie) onTapLikedButton;

  const MoviesBuilder({
    super.key,
    required this.movies,
    required this.onTap,
    required this.loadMore,
    required this.onTapLikedButton,
  });

  @override
  State<MoviesBuilder> createState() => _MoviesBuilderState();
}

class _MoviesBuilderState extends State<MoviesBuilder> {
  final ScrollController _scrollController = ScrollController();

  void scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      widget.loadMore();
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(
      scrollListener,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MovieLikedBloc, MovieLikedState>(
      builder: (context, state) {
        return ListView.builder(
          controller: _scrollController,
          itemCount: widget.movies.length,
          itemBuilder: (context, index) {
            final Movie movie = widget.movies[index];
            final bool isLiked = state.movieLiked
                .map(
                  (e) => e.movie.id,
                )
                .contains(
                  movie.id,
                );
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: BuildMovieItem(
                movie: movie,
                onTap: () => widget.onTap(
                  movie,
                ),
                isLiked: isLiked,
                onTapLikedButton: () => widget.onTapLikedButton(
                  movie,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
