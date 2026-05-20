import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sanchez_post2_u9/model/product.dart';
import 'package:sanchez_post2_u9/screen/product_list_screen.dart';

void main() {
  testWidgets('ProductCard light theme matches golden', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light(useMaterial3: true),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 360,
              child: ProductCard(
                product: const Product(
                  id: '1',
                  name: 'Libro Flutter',
                  price: 39.99,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await expectLater(
      find.byType(ProductCard),
      matchesGoldenFile('../goldens/product_card_light.png'),
    );
  });

  testWidgets('ProductCard dark theme matches golden', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(useMaterial3: true),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 360,
              child: ProductCard(
                product: const Product(
                  id: '1',
                  name: 'Libro Flutter',
                  price: 39.99,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await expectLater(
      find.byType(ProductCard),
      matchesGoldenFile('../goldens/product_card_dark.png'),
    );
  });
}
