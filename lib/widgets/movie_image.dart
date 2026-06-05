import 'package:flutter/material.dart';

class MovieImage extends StatelessWidget {
  const MovieImage({super.key, required this.movie, this.fit = BoxFit.cover});

  final Map<String, String> movie;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final assetPath = movie['assetPath'];
    final imageUrl = movie['imageUrl'] ?? '';

    if (assetPath != null && assetPath.isNotEmpty) {
      return Image.asset(
        assetPath,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return _NetworkMovieImage(url: imageUrl, fit: fit);
        },
      );
    }

    return _NetworkMovieImage(url: imageUrl, fit: fit);
  }
}

class _NetworkMovieImage extends StatelessWidget {
  const _NetworkMovieImage({required this.url, required this.fit});

  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) {
      return const _MovieImagePlaceholder();
    }

    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return const _MovieImagePlaceholder();
      },
    );
  }
}

class _MovieImagePlaceholder extends StatelessWidget {
  const _MovieImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF303030), Color(0xFF151515)],
        ),
      ),
      child: Center(
        child: Icon(Icons.movie_outlined, color: Color(0xFFE50914), size: 48),
      ),
    );
  }
}
