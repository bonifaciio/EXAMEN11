import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_2/main.dart';
import 'package:flutter_application_2/data/movie_data.dart';
import 'package:flutter_application_2/widgets/movie_image.dart';
import 'package:flutter_application_2/widgets/movie_card.dart';

void main() {
  testWidgets('muestra la pantalla principal y sus secciones', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StreamingApp());

    expect(find.text('NETFLIX'), findsOneWidget);
    expect(find.text('Películas y series ilimitadas'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -700));
    await tester.pumpAndSettle();

    expect(find.text('Tendencias'), findsOneWidget);
    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('el botón Series abre su catálogo', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StreamingApp());
    await tester.tap(find.widgetWithText(TextButton, 'Series'));
    await tester.pumpAndSettle();

    expect(
      find.text('Historias para disfrutar capítulo a capítulo.'),
      findsOneWidget,
    );
    expect(find.byType(MovieCard), findsWidgets);
  });

  testWidgets('Amor en Lima usa una imagen local', (tester) async {
    final movie = movies.firstWhere((item) => item['title'] == 'Amor en Lima');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 190,
            height: 220,
            child: MovieImage(movie: movie),
          ),
        ),
      ),
    );

    expect(movie['assetPath'], 'assets/images/amor_en_lima.png');
    expect(find.byType(Image), findsOneWidget);
  });
}
