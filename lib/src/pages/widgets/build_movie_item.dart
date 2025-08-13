import 'package:flutter/material.dart';

import '../../model/movie/movie.dart';
import '../../widgets/custom_container.dart';

class BuildMovieItem extends StatelessWidget {
  final VoidCallback onTap;
  final Movie movie;
  final bool isFavorite;

  const BuildMovieItem({
    super.key,
    required this.movie,
    required this.onTap,
    required this.isFavorite,
  });

  String getImageUrl(String path, {String size = 'w500'}) {
    return 'https://image.tmdb.org/t/p/$size$path';
  }

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      height: 140.0,
      padding: const EdgeInsets.all(8.0),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // Постер
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: movie.posterPath != null
                ? Image.network(
                    getImageUrl(movie.posterPath!, size: 'w185'),
                    width: 90,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 90,
                    height: double.infinity,
                    color: Colors.grey.shade300,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.movie,
                      color: Colors.grey.shade700,
                      size: 40,
                    ),
                  ),
          ),
          const SizedBox(width: 12.0),

          // Информация о фильме
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Название
                Text(
                  movie.originalTitle ?? 'Без названия',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6.0),

                // Дата выхода
                if (movie.releaseDate != null)
                  Text(
                    'Дата выхода: ${movie.title}',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),

                const Spacer(),

                // Рейтинг
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      movie.voteAverage?.toStringAsFixed(1) ?? '0.0',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Center(
            child: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
