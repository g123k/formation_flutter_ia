import 'package:dio/dio.dart';
import 'package:fake_api/fake_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formation_flutter_ia/app.dart';
import 'package:formation_flutter_ia/products/product.dart';
import 'package:formation_flutter_ia/products/product_repository.dart';
import 'package:formation_flutter_ia/providers.dart';

import 'fakes/fake_product_repository.dart';

/// Starts the app at [location], with fakes and the same settings as `main`.
Future<void> pumpApp(
  WidgetTester tester, {
  String location = '/',
  ProductRepository? products,
  HttpClientAdapter? api,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: <Override>[
        productRepositoryProvider.overrideWithValue(
          products ?? FakeProductRepository(<Product>[keyboard]),
        ),
        dioProvider.overrideWithValue(
          createDio()
            ..httpClientAdapter = api ?? FakeApiAdapter(latency: .zero),
        ),
      ],
      child: FormationApp(initialLocation: location),
    ),
  );
  await tester.pumpAndSettle();
}
