import 'package:flutter/material.dart';

import '../../../../model/movie/movie.dart';
import '../../../../model/movie_liked/movie_liked.dart';
import '../../../widgets/build_movie_item.dart';


class MovieLikedBuilder extends StatefulWidget {
  final List<MovieLiked> movies;
  final Function(MovieLiked) onTap;
  final VoidCallback loadMore;
  final Function(Movie movie) onTapLikedButton;

  const MovieLikedBuilder({
    super.key,
    required this.movies,
    required this.onTap,
    required this.loadMore,
    required this.onTapLikedButton,
  });

  @override
  State<MovieLikedBuilder> createState() => _MovieLikedBuilderState();
}

class _MovieLikedBuilderState extends State<MovieLikedBuilder> {
  // final ScrollController _scrollController = ScrollController();
  //
  // void scrollListener() {
  //   if (_scrollController.position.pixels >=
  //       _scrollController.position.maxScrollExtent - 300) {
  //     widget.loadMore();
  //   }
  // }

  // @override
  // void initState() {
  //   super.initState();
  //   _scrollController.addListener(
  //     scrollListener,
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // controller: _scrollController,
      itemCount: widget.movies.length,
      itemBuilder: (context, index) {
        final MovieLiked movieLiked = widget.movies[index];

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: BuildMovieItem(
            movie: movieLiked.movie,
            onTap: () => widget.onTap(
              movieLiked,
            ),
            isLiked: true,
            onTapLikedButton: () => widget.onTapLikedButton(
              movieLiked.movie,
            ),
          ),
        );
      },
    );
  }
}
