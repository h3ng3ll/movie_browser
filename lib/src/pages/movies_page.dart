import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/movie_liked_bloc/movie_liked_bloc.dart';
import '../model/movie/movie.dart';
import '../routes/presentation/error_page.dart';
import '../routes/presentation/loading_data_widget.dart';
import 'bloc/movies_page_bloc/movies_page_bloc.dart';
import 'pages/movie_detailed_page/movie_detailed_page.dart';
import 'widgets/movies_builder.dart';

class MoviesPage extends StatelessWidget {
  const MoviesPage({super.key});

  void onTapMovie(BuildContext context, Movie movie) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviesDetailedPage(
          movie: movie,
        ),
      ),
    );
  }

  void loadMore(
    BuildContext context,
  ) {
    context.read<MoviesPageBloc>().add(
      MoviesPageEvent.loadMore(),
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
                  style: TextStyle(
                    fontSize: 24
                  ),
                ),
              ],
            ),
            Spacer(),
          ],
        ),
        body: BlocBuilder<MoviesPageBloc, MoviesPageState>(
          builder: (context, state) {
            if (state.status == MoviesPageStatus.failed) {
              return ErrorPage(
                message: state.errorMessage,
              );
            } else if (state.status == MoviesPageStatus.loading) {
              return LoadingDataWidget();
            }

            return MoviesBuilder(
              movies: state.moviesPgState.results,
              onTap: (Movie movie) => onTapMovie(
                context,
                movie,
              ),
              loadMore: () => loadMore(
                context,
              ),
              onTapLikedButton: (Movie movie) => onTapLikedButton(
                context,
                movie,
              ),
            );
          },
        ),
      ),
    );
  }
}
