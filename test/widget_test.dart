import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Pavlova UI smoke test', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(const MyApp());

    // Wait for UI to load
    await tester.pumpAndSettle();

    // Check title exists
    expect(find.text('Strawberry Pavlova'), findsOneWidget);

    // Check description exists
    expect(find.textContaining('meringue'), findsOneWidget);

    // Check reviews text
    expect(find.textContaining('170 Reviews'), findsOneWidget);

    // Check icons exist
    expect(find.byIcon(Icons.kitchen), findsOneWidget);
    expect(find.byIcon(Icons.timer), findsOneWidget);
    expect(find.byIcon(Icons.restaurant), findsOneWidget);
  });
}