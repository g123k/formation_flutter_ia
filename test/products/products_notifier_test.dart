import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formation_flutter_ia/products/product.dart';
import 'package:formation_flutter_ia/products/products_notifier.dart';
import 'package:formation_flutter_ia/providers.dart';

import '../fakes/fake_product_repository.dart';

void main() {
  test('loads the products from the repository', () async {
    final ProviderContainer container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: <Override>[
        productRepositoryProvider.overrideWithValue(
          FakeProductRepository(<Product>[keyboard]),
        ),
      ],
    );

    expect(await container.read(productsProvider.future), <Product>[keyboard]);
  });
}
