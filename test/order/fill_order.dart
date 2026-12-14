import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> fillOrder(WidgetTester tester) async {
  await tester.enterText(
    find.byKey(const ValueKey<String>('name')),
    'Ada Lovelace',
  );
  await tester.enterText(
    find.byKey(const ValueKey<String>('email')),
    'ada@example.com',
  );
}
