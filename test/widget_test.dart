import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// 👇 importa la clase real del app
import 'package:play_x/app.dart'; // cambia play_x si tu name: es otro

void main() {
  testWidgets('MusifyApp builds home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MusifyApp());
    await tester.pumpAndSettle();

    // Título en el SliverAppBar de Home
    expect(find.text('Musify.'), findsOneWidget);

    // Destinos del bottom navigation
    expect(find.byIcon(Icons.home_outlined), findsOneWidget);
    expect(find.byIcon(Icons.search_rounded), findsOneWidget);
    expect(find.byIcon(Icons.library_music_outlined), findsOneWidget);
    expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
  });
}
