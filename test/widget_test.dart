import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('menampilkan kos dan memfilter berdasarkan nama', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Kamboja'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Cempaka');
    await tester.pump();

    expect(find.text('Kos Cempaka'), findsOneWidget);
    expect(find.text('Kos Melati'), findsNothing);
    expect(find.text('Kos Kamboja'), findsNothing);
  });
}
