import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_orders_adapter.dart';
import '../pump_app.dart';
import 'fill_order.dart';

void main() {
  Future<void> pumpOrder(WidgetTester tester, FakeOrdersAdapter adapter) =>
      pumpApp(tester, location: '/products/1/order', api: adapter);

  testWidgets('a valid order opens its confirmation', (
    WidgetTester tester,
  ) async {
    await pumpOrder(tester, FakeOrdersAdapter());

    await fillOrder(tester);
    await tester.tap(find.text('Valider'));
    await tester.pumpAndSettle();

    expect(find.text('Commande enregistrée'), findsOne);
    expect(find.text('CMD-1001'), findsOne);
  });

  testWidgets('an empty form is not sent', (WidgetTester tester) async {
    final FakeOrdersAdapter adapter = FakeOrdersAdapter();
    await pumpOrder(tester, adapter);

    await tester.tap(find.text('Valider'));
    await tester.pumpAndSettle();

    expect(find.text('Indiquez votre nom'), findsOne);
    expect(find.text('Indiquez une adresse valide'), findsOne);
    expect(adapter.lastBody, isNull);
  });

  testWidgets('a refused order shows an error', (WidgetTester tester) async {
    await pumpOrder(tester, FakeOrdersAdapter(status: 500));

    await fillOrder(tester);
    await tester.tap(find.text('Valider'));
    await tester.pumpAndSettle();

    expect(find.text('Une erreur est survenue'), findsOne);
  });
}
