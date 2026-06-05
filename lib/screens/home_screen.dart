import 'package:flutter/material.dart';

import '../data/movie_data.dart';
import '../widgets/benefit_card.dart';
import '../widgets/movie_card.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String heroImage =
      'https://images.unsplash.com/photo-1485846234645-a62644f84728?auto=format&fit=crop&w=2000&q=90';

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final heroHeight = (screenHeight - 68).clamp(520.0, 900.0);
    final bool wideScreen = MediaQuery.sizeOf(context).width >= 720;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: const Text(
          'NETFLIX',
          style: TextStyle(
            color: Color(0xFFE50914),
            fontSize: 27,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
          ),
        ),
        actions: wideScreen
            ? _desktopMenu(context)
            : [
                PopupMenuButton<String>(
                  tooltip: 'Abrir menú',
                  icon: const Icon(Icons.menu),
                  onSelected: (value) => _openSection(context, value),
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: '/', child: Text('Inicio')),
                    PopupMenuItem(value: '/series', child: Text('Series')),
                    PopupMenuItem(value: '/movies', child: Text('Películas')),
                    PopupMenuItem(value: '/my-list', child: Text('Mi lista')),
                  ],
                ),
                const SizedBox(width: 8),
              ],
      ),
      body: ListView(
        children: [
          _HeroSection(wideScreen: wideScreen, height: heroHeight),
          _MovieSection(title: 'Tendencias', items: movies.sublist(0, 6)),
          _MovieSection(
            title: 'Series populares',
            items: [...movies.sublist(3), ...movies.sublist(0, 2)],
          ),
          _MovieSection(
            title: 'Películas recomendadas',
            items: movies.reversed.toList(),
          ),
          const SectionTitle('Mucho más para disfrutar'),
          const _BenefitsSection(),
          const SectionTitle('Preguntas frecuentes'),
          const _FaqSection(),
          const _LocalAssetFooter(),
        ],
      ),
    );
  }

  List<Widget> _desktopMenu(BuildContext context) {
    const menuItems = [
      ('Inicio', '/'),
      ('Series', '/series'),
      ('Películas', '/movies'),
      ('Mi lista', '/my-list'),
    ];

    return [
      for (final item in menuItems)
        TextButton(
          onPressed: () => _openSection(context, item.$2),
          child: Text(item.$1, style: const TextStyle(color: Colors.white)),
        ),
      const SizedBox(width: 14),
    ];
  }

  void _openSection(BuildContext context, String route) {
    if (route == '/') {
      Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
      return;
    }

    Navigator.pushNamed(context, route);
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.wideScreen, required this.height});

  final bool wideScreen;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            HomeScreen.heroImage,
            fit: BoxFit.cover,
            alignment: Alignment.center,
            errorBuilder: (context, error, stackTrace) {
              return const ColoredBox(color: Color(0xFF202020));
            },
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Color(0xEE000000),
                  Color(0x88000000),
                  Color(0x22000000),
                ],
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x22000000),
                  Color(0x33000000),
                  Color(0xFF080808),
                ],
              ),
            ),
          ),
          Align(
            alignment: wideScreen ? Alignment.centerLeft : Alignment.bottomLeft,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                wideScreen ? 56 : 22,
                30,
                22,
                wideScreen ? 30 : 42,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 660),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Películas y series ilimitadas',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: wideScreen ? 52 : 38,
                      ),
                    ),
                    const SizedBox(height: 17),
                    const Text(
                      'Disfruta donde quieras. Cancela cuando quieras.',
                      style: TextStyle(
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/movies'),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Comenzar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MovieSection extends StatelessWidget {
  const _MovieSection({required this.title, required this.items});

  final String title;
  final List<Map<String, String>> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title),
        SizedBox(
          height: 290,
          child: ListView.builder(
            padding: const EdgeInsets.only(left: 20),
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) => MovieCard(movie: items[index]),
          ),
        ),
      ],
    );
  }
}

class _BenefitsSection extends StatelessWidget {
  const _BenefitsSection();

  @override
  Widget build(BuildContext context) {
    final benefits = [
      const BenefitCard(
        icon: Icons.devices_rounded,
        title: 'Ver en cualquier dispositivo',
        description:
            'Disfruta tus historias favoritas en celular, tablet, laptop o TV.',
      ),
      const BenefitCard(
        icon: Icons.download_for_offline_rounded,
        title: 'Descargar contenido',
        description:
            'Guarda tus títulos preferidos y míralos incluso sin conexión.',
      ),
      const BenefitCard(
        icon: Icons.child_care_rounded,
        title: 'Perfiles para niños',
        description:
            'Crea un espacio entretenido con contenido pensado para los pequeños.',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 850) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                for (final benefit in benefits) ...[
                  SizedBox(height: 190, child: benefit),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            height: 200,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var index = 0; index < benefits.length; index++) ...[
                  Expanded(child: benefits[index]),
                  if (index < benefits.length - 1) const SizedBox(width: 12),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FaqSection extends StatelessWidget {
  const _FaqSection();

  @override
  Widget build(BuildContext context) {
    const questions = [
      (
        '¿Qué puedo ver?',
        'Películas, series y documentales ficticios para esta demostración.',
        Icons.live_tv_rounded,
      ),
      (
        '¿Dónde puedo usar la aplicación?',
        'La interfaz es responsive y se adapta a móvil, web y escritorio.',
        Icons.phone_android_rounded,
      ),
      (
        '¿La aplicación consume una API?',
        'No. Los datos están guardados localmente en una lista de mapas.',
        Icons.storage_rounded,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          for (final question in questions)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: Icon(
                  question.$3,
                  color: Theme.of(context).primaryColor,
                ),
                title: Text(
                  question.$1,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: Text(question.$2),
                ),
                trailing: const Icon(Icons.add),
              ),
            ),
        ],
      ),
    );
  }
}

class _LocalAssetFooter extends StatelessWidget {
  const _LocalAssetFooter();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 42),
      child: Column(
        children: [
          // Imagen local registrada en pubspec.yaml.
          Image.asset('assets/images/app_logo.png', width: 48, height: 48),
          const SizedBox(height: 10),
          Text(
            'Proyecto académico desarrollado con Flutter',
            style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
