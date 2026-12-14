import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/error_view.dart';
import 'price_format.dart';
import 'product.dart';
import 'product_tile.dart';
import 'products_notifier.dart';

class ProductsPage extends ConsumerWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Product>> products = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: products.when(
        skipLoadingOnRefresh: false,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) => ErrorView(
          message: 'Impossible de charger les produits.',
          onRetry: () => ref.invalidate(productsProvider),
        ),
        data: (List<Product> products) => ListView.builder(
          itemCount: products.length,
          itemBuilder: (BuildContext context, int index) =>
              _ProductRow(product: products[index]),
        ),
      ),
    );
  }
}

class _ProductRow extends StatelessWidget {
  const _ProductRow({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: ValueKey<String>('product_${product.id}'),
      leading: ProductTile(category: product.category),
      title: Text(product.title, maxLines: 1, overflow: .ellipsis),
      subtitle: Text(formatPrice(product.price)),
      trailing: const Icon(Icons.chevron_right),
      contentPadding: const .symmetric(horizontal: 16.0, vertical: 8.0),
      onTap: () => context.go('/products/${product.id}'),
    );
  }
}
