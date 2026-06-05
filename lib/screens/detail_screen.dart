import 'package:flutter/material.dart';

import '../widgets/movie_image.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    final movie = arguments is Map<String, String>
        ? arguments
        : <String, String>{
            'title': 'Contenido no disponible',
            'category': 'Sin categoría',
            'imageUrl': '',
            'description': 'No se recibió información para mostrar.',
          };

    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wideScreen = constraints.maxWidth >= 720;
                final image = _DetailImage(movie: movie);
                final information = _MovieInformation(movie: movie);

                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: wideScreen
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: image),
                            const SizedBox(width: 34),
                            Expanded(child: information),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            image,
                            const SizedBox(height: 28),
                            information,
                          ],
                        ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailImage extends StatelessWidget {
  const _DetailImage({required this.movie});

  final Map<String, String> movie;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: MovieImage(movie: movie),
      ),
    );
  }
}

class _MovieInformation extends StatelessWidget {
  const _MovieInformation({required this.movie});

  final Map<String, String> movie;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            movie['title']!,
            style: Theme.of(
              context,
            ).textTheme.displayLarge?.copyWith(fontSize: 40),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFFE50914).withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE50914)),
            ),
            child: Text(
              movie['category']!,
              style: const TextStyle(
                color: Color(0xFFFF737A),
                fontWeight: FontWeight.bold,
                letterSpacing: 0.4,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            movie['description']!,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade300),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${movie['title']} se agregó a tu lista'),
                    ),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Agregar a mi lista'),
              ),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Volver'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
