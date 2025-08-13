import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/movie_liked_bloc/movie_liked_bloc.dart';
import '../../model/movie/movie.dart';
import '../../widgets/custom_tab_bar/custom_tab_bar.dart';
import '../../widgets/padding/horizontal_padding.dart';
import '../bloc/movies_page_bloc/movies_page_bloc.dart';
import '../movies_page.dart';
import '../pages/favorite_movies_page/favorite_movies_page.dart';
import '../pages/movie_detailed_page/movie_detailed_page.dart';

class MoviesTabBar extends StatelessWidget {
  const MoviesTabBar({super.key});

  void onTapMovie(BuildContext context, Movie movie) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviesDetailedPage(
          movie: movie,
        ),
      ),
    );
  }

  void onTapLikedButton(
    BuildContext context,
    Movie movie,
  ) {
    context.read<MovieLikedBloc>().add(
      MovieLikedEvent.toggle(
        movie: movie,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MoviesPageBloc()
        ..add(
          MoviesPageEvent.fetchTrending(),
        ),
      child: Scaffold(
        appBar: AppBar(
          actions: [
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Movies',
                  style: TextStyle(fontSize: 24),
                ),
              ],
            ),
            Spacer(),
          ],
        ),
        body: HorizontalPadding(
          child: Center(
            child: DefaultTabController(
              length: 2,
              child: Column(
                // mainAxisAlignment: MainAxisAlignment,
                // crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTabBar(
                    height: 45.0,
                    tabs: [
                      Tab(
                        text: 'Popular',
                      ),
                      Tab(
                        text: 'Favorite',
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        MoviesPage(
                          onTapMovie: (Movie movie) =>
                              onTapMovie(context, movie),
                          onTapLikedButton: (Movie movie) => onTapLikedButton(
                            context,
                            movie,
                          ),
                        ),
                        FavoriteMoviesPage(
                          onTapMovie: (Movie movie) =>
                              onTapMovie(context, movie),
                          onTapLikedButton: (Movie movie) => onTapLikedButton(
                            context,
                            movie,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
