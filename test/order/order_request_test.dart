import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_orders_adapter.dart';
import '../pump_app.dart';
import 'fill_order.dart';

void main() {
  testWidgets('the order has the body that the API expects', (
    WidgetTester tester,
  ) async {
    final FakeOrdersAdapter adapter = FakeOrdersAdapter();
    await pumpApp(tester, location: '/products/1/order', api: adapter);

    await fillOrder(tester);
    await tester.tap(find.text('Valider'));
    await tester.pumpAndSettle();

    expect(adapter.lastBody, <String, Object>{
      'product_id': '1',
      'quantity': 1,
      'name': 'Ada Lovelace',
      'email': 'ada@example.com',
    });
  });
}
