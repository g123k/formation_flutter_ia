import 'package:flutter_test/flutter_test.dart';
import 'package:formation_flutter_ia/products/product.dart';

import '../fakes/fake_product_repository.dart';
import '../pump_app.dart';

void main() {
  late FakeProductRepository repository;

  setUp(() {
    repository = FakeProductRepository(<Product>[keyboard]);
  });

  testWidgets('shows the product, then opens its order', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, location: '/products/1', products: repository);

    expect(find.text('Clavier'), findsOne);
    expect(find.text('89,90\u00A0€'), findsOne);
    expect(find.text('En stock\u00A0: 14'), findsOne);

    await tester.tap(find.text('Commander'));
    await tester.pumpAndSettle();

    expect(find.text('Quantité'), findsOne);
  });

  testWidgets('shows an error, then retries', (WidgetTester tester) async {
    repository.error = Exception('500');
    await pumpApp(tester, location: '/products/1', products: repository);
    expect(find.text('Impossible de charger ce produit.'), findsOne);

    repository.error = null;
    await tester.tap(find.text('Réessayer'));
    await tester.pumpAndSettle();

    expect(find.text('Clavier'), findsOne);
  });
}
