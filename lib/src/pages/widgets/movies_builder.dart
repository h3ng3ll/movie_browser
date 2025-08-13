import 'package:flutter/material.dart';

import '../../model/movie/movie.dart';
import 'build_movie_item.dart';

class MoviesBuilder extends StatefulWidget {
  final List<Movie> movies;
  final Function(Movie) onTap;
  final VoidCallback loadMore;

  const MoviesBuilder({
    super.key,
    required this.movies,
    required this.onTap,
    required this.loadMore,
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
    return ListView.builder(
      controller: _scrollController,
      itemCount: widget.movies.length,
      itemBuilder: (context, index) {
        final Movie movie = widget.movies[index];
        return BuildMovieItem(
          movie: movie,
          onTap: () => widget.onTap(
            movie,
          ),
          isFavorite: false,
        );
      },
    );
  }
}
