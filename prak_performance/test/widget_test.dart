import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prak_performance/main.dart';

void main() {
  testWidgets('Menampilkan tab Sebelum dan Sesudah Optimasi', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Sebelum Optimasi (Heavy)'), findsOneWidget);
    expect(find.text('Favorit: 0 | Build: 1x'), findsOneWidget);

    await tester.tap(find.text('Tambah (+)'));
    await tester.pump();
    expect(find.text('Favorit: 1 | Build: 2x'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.rocket_launch_outlined));
    await tester.pump();

    expect(find.text('Sesudah Optimasi (Optimal)'), findsOneWidget);
    expect(find.text('Favorit: 0 | Lazy List (500 item)'), findsOneWidget);

    await tester.tap(find.text('Tambah (+)'));
    await tester.pump();
    expect(find.text('Favorit: 1 | Lazy List (500 item)'), findsOneWidget);
  });
}
