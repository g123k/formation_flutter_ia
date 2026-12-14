import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

import '../providers.dart';
import 'product.dart';

final FutureProviderFamily<Product, String> productProvider = FutureProvider
    .autoDispose
    .family<Product, String>(
      (Ref ref, String id) =>
          ref.watch(productRepositoryProvider).fetchProduct(id),
    );
