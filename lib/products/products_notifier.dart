import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';
import 'product.dart';
import 'product_repository.dart';

final AsyncNotifierProvider<ProductsNotifier, List<Product>> productsProvider =
    AsyncNotifierProvider<ProductsNotifier, List<Product>>(
      ProductsNotifier.new,
    );

class ProductsNotifier extends AsyncNotifier<List<Product>> {
  @override
  Future<List<Product>> build() {
    final ProductRepository repository = ref.watch(productRepositoryProvider);
    return repository.fetchProducts();
  }
}
