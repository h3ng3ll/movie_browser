import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/movie_liked_bloc/movie_liked_bloc.dart';
import '../../../model/movie/movie.dart';
import '../../../widgets/custom_container.dart';

class MoviesDetailedPage extends StatelessWidget {
  final Movie movie;

  const MoviesDetailedPage({
    super.key,
    required this.movie,
  });

  String get _title => movie.originalTitle ?? movie.title ?? 'Без названия';

  String? get _year {
    final rd = movie.releaseDate;
    if (rd == null) return null;
    return rd.length >= 4 ? rd.substring(0, 4) : rd;
  }

  String get _overview => movie.overview?.trim().isNotEmpty == true
      ? movie.overview!.trim()
      : 'Описание недоступно.';

  String? get _posterPath => movie.posterPath;

  String _imageUrl(String path, {String size = 'w500'}) {
    return 'https://image.tmdb.org/t/p/$size$path';
  }

  void _toggleFavorite(BuildContext context, bool isLiked) {
    context.read<MovieLikedBloc>().add(
      MovieLikedEvent.toggle(
        movie: movie,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = Colors.black;

    final bool isLiked = context
        .watch<MovieLikedBloc>()
        .state
        .movieLiked
        .map(
          (e) => e.movie.id,
        )
        .contains(
          movie.id,
        );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Постер
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _posterPath != null
                    ? AspectRatio(
                        aspectRatio: 2 / 3,
                        child: Image.network(
                          _imageUrl(_posterPath!, size: 'w780'),
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _PosterFallback(),
                          loadingBuilder: (ctx, child, progress) {
                            if (progress == null) return child;
                            return const _PosterShimmer();
                          },
                        ),
                      )
                    : const _PosterFallback(),
              ),
              const SizedBox(height: 16),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      _title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                  ),
                  if (_year != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(
                          alpha: 0.06,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _year!,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: textColor.withValues(
                            alpha: 0.75,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),

              CustomContainer(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                onTap: () => _toggleFavorite(
                  context,
                  isLiked,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isLiked
                          ? 'Удалить из избранного'
                          : 'Добавить в избранное',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              Text(
                'Full description',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(
                    alpha: 0.04,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _overview,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.35,
                    color: textColor.withValues(
                      alpha: 0.9,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _PosterFallback extends StatelessWidget {
  const _PosterFallback();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2 / 3,
      child: Container(
        color: Colors.grey.shade300,
        alignment: Alignment.center,
        child: Icon(
          Icons.movie,
          size: 56,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }
}

class _PosterShimmer extends StatelessWidget {
  const _PosterShimmer();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2 / 3,
      child: Container(
        alignment: Alignment.center,
        color: Colors.grey.shade200,
        child: const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2.2),
        ),
      ),
    );
  }
}
