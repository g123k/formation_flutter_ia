import 'package:flutter_test/flutter_test.dart';
import 'package:formation_flutter_ia/products/product.dart';

import '../fakes/fake_product_repository.dart';
import '../pump_app.dart';

void main() {
  testWidgets('a long title fits on the product page', (
    WidgetTester tester,
  ) async {
    const Product headphones = Product(
      id: '4',
      title:
          'Casque Bluetooth à réduction de bruit active Harmonie Pro 700, '
          'édition limitée',
      price: 249.9,
      stock: 15,
      category: .audio,
      description: 'Il coupe le bruit du train.',
    );
    await pumpApp(
      tester,
      location: '/products/4',
      products: FakeProductRepository(<Product>[headphones]),
    );

    expect(tester.takeException(), isNull);
    expect(find.text(headphones.title), findsOne);
  });
}
