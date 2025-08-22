// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/main.dart';
import 'package:shopping_cart/providers/cart_provider.dart';

void main() {
  testWidgets('Shopping cart app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app title is displayed
    expect(find.text('Boutique en ligne'), findsOneWidget);

    // Verify that the main page title is displayed
    expect(find.text('Découvrez nos produits'), findsOneWidget);

    // Verify that products are displayed
    expect(find.text('iPhone 15 Pro'), findsOneWidget);
    expect(find.text('MacBook Air M2'), findsOneWidget);

    // Verify that the cart icon is present
    expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
  });

  testWidgets('Cart provider integration test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the cart provider is available
    final cartProvider =
        tester.element(find.byType(MaterialApp)).read<CartProvider>();
    expect(cartProvider, isNotNull);

    // Verify initial cart state
    expect(cartProvider.itemCount, 0);
    expect(cartProvider.totalAmount, 0.0);
  });

  testWidgets('Product display test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that all 8 products are displayed
    expect(find.text('iPhone 15 Pro'), findsOneWidget);
    expect(find.text('MacBook Air M2'), findsOneWidget);
    expect(find.text('AirPods Pro'), findsOneWidget);
    expect(find.text('iPad Air'), findsOneWidget);
    expect(find.text('Apple Watch Series 9'), findsOneWidget);
    expect(find.text('HomePod mini'), findsOneWidget);
    expect(find.text('Magic Keyboard'), findsOneWidget);
    expect(find.text('Studio Display'), findsOneWidget);

    // Verify that prices are displayed
    expect(find.text('1199.99 €'), findsOneWidget);
    expect(find.text('1299.99 €'), findsOneWidget);
    expect(find.text('249.99 €'), findsOneWidget);
  });
}
