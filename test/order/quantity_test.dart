import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../fakes/fake_orders_adapter.dart';
import '../pump_app.dart';
import 'fill_order.dart';

void main() {
  final Finder plus = find.byKey(const ValueKey<String>('quantity_plus'));
  final Finder minus = find.byKey(const ValueKey<String>('quantity_minus'));
  final Finder quantity = find.byKey(const ValueKey<String>('quantity'));

  testWidgets('+ and - change the quantity, never below 1', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, location: '/products/1/order');
    expect(tester.widget<Text>(quantity).data, '1');

    await tester.tap(plus);
    await tester.pump();
    expect(tester.widget<Text>(quantity).data, '2');

    await tester.tap(minus);
    await tester.pump();
    await tester.tap(minus);
    await tester.pump();
    expect(tester.widget<Text>(quantity).data, '1');
  });

  testWidgets('the order has the chosen quantity', (WidgetTester tester) async {
    final FakeOrdersAdapter adapter = FakeOrdersAdapter();
    await pumpApp(tester, location: '/products/1/order', api: adapter);

    await tester.tap(plus);
    await fillOrder(tester);
    await tester.tap(find.text('Valider'));
    await tester.pumpAndSettle();

    expect(adapter.lastBody, containsPair('quantity', 2));
  });
}
