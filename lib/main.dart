import 'package:flutter/material.dart';

import 'data/movie_data.dart';
import 'screens/detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/library_screen.dart';

void main() {
  runApp(const StreamingApp());
}

class StreamingApp extends StatelessWidget {
  const StreamingApp({super.key});

  static const Color netflixRed = Color(0xFFE50914);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Streaming Perú',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080808),
        primaryColor: netflixRed,
        colorScheme: ColorScheme.fromSeed(
          seedColor: netflixRed,
          brightness: Brightness.dark,
          surface: const Color(0xFF181818),
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 46,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.2,
            height: 1.05,
          ),
          titleLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
          bodyMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF080808),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF181818),
          elevation: 5,
          shadowColor: Colors.black.withValues(alpha: 0.45),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: netflixRed,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
      routes: {
        '/': (context) => const HomeScreen(),
        '/detail': (context) => const DetailScreen(),
        '/series': (context) => LibraryScreen(
          title: 'Series',
          subtitle: 'Historias para disfrutar capítulo a capítulo.',
          items: [...movies.sublist(3), ...movies.sublist(0, 2)],
        ),
        '/movies': (context) => LibraryScreen(
          title: 'Películas',
          subtitle: 'Una selección de aventuras para todos los gustos.',
          items: movies.reversed.toList(),
        ),
        '/my-list': (context) => LibraryScreen(
          title: 'Mi lista',
          subtitle: 'Tus títulos guardados para ver más tarde.',
          items: [movies[0], movies[4], movies[7]],
        ),
      },
    );
  }
}
