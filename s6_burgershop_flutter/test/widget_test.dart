import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:s6_burgershop_flutter/main.dart';

void main() {
  testWidgets('Catalog screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CamisetaShopApp());

    // Verify that our store title appears.
    expect(find.text('Tienda de Camisetas'), findsOneWidget);
    expect(find.text('Camiseta Básica Negra'), findsOneWidget);
  });
}
