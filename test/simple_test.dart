import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shopping_cart/main.dart';

void main() {
  testWidgets('App can be built without errors', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app can be built without throwing exceptions
    expect(find.byType(MaterialApp), findsOneWidget);

    // Verify that the main page title is displayed
    expect(find.text('Boutique en ligne'), findsOneWidget);
  });
}
