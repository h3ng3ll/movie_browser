import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/movie/movie.dart';
import '../routes/presentation/error_page.dart';
import '../routes/presentation/loading_data_widget.dart';
import 'bloc/movies_page_bloc/movies_page_bloc.dart';
import 'widgets/movies_builder.dart';

class MoviesPage extends StatelessWidget {
  final Function(Movie) onTapMovie;
  final Function(Movie) onTapLikedButton;

  const MoviesPage({
    super.key,
    required this.onTapMovie,
    required this.onTapLikedButton,
  });

  void loadMore(
    BuildContext context,
  ) {
    context.read<MoviesPageBloc>().add(
      MoviesPageEvent.loadMore(),
    );
  }

  void load(
    BuildContext context,
  ) {
    context.read<MoviesPageBloc>().add(
      MoviesPageEvent.fetchTrending(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MoviesPageBloc, MoviesPageState>(
        builder: (context, state) {
          if (state.status == MoviesPageStatus.failed) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ErrorPage(
                  message: state.errorMessage,
                ),
                ElevatedButton(
                  onPressed: () => load(context),
                  child: Text(
                    'Try Again',
                  ),
                ),
              ],
            );
          } else if (state.status == MoviesPageStatus.loading) {
            return LoadingDataWidget();
          }

          return MoviesBuilder(
            movies: state.moviesPgState.results,
            onTap: (Movie movie) => onTapMovie(
              movie,
            ),
            loadMore: () => loadMore(
              context,
            ),
            onTapLikedButton: (Movie movie) => onTapLikedButton(
              movie,
            ),
          );
        },
      ),
    );
  }
}
