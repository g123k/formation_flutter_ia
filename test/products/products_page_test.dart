import 'package:flutter_test/flutter_test.dart';
import 'package:formation_flutter_ia/products/product.dart';

import '../fakes/fake_product_repository.dart';
import '../pump_app.dart';

void main() {
  late FakeProductRepository repository;

  setUp(() {
    repository = FakeProductRepository(<Product>[keyboard, speaker]);
  });

  testWidgets('lists the products with their price', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, products: repository);

    expect(find.text('Clavier'), findsOne);
    expect(find.text('89,90\u00A0€'), findsOne);
    expect(find.text('Enceinte'), findsOne);
  });

  testWidgets('opens a product', (WidgetTester tester) async {
    await pumpApp(tester, products: repository);

    await tester.tap(find.text('Enceinte'));
    await tester.pumpAndSettle();

    expect(find.text('Une enceinte portable.'), findsOne);
  });

  testWidgets('shows an error, then retries', (WidgetTester tester) async {
    repository.error = Exception('500');
    await pumpApp(tester, products: repository);
    expect(find.text('Impossible de charger les produits.'), findsOne);

    repository.error = null;
    await tester.tap(find.text('Réessayer'));
    await tester.pumpAndSettle();

    expect(find.text('Clavier'), findsOne);
  });
}
