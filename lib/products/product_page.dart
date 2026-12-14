import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/error_view.dart';
import 'price_format.dart';
import 'product.dart';
import 'product_provider.dart';
import 'product_tile.dart';

class ProductPage extends ConsumerWidget {
  const ProductPage({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<Product> product = ref.watch(productProvider(productId));

    return Scaffold(
      appBar: AppBar(title: const Text('Fiche produit')),
      body: product.when(
        skipLoadingOnRefresh: false,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) => ErrorView(
          message: 'Impossible de charger ce produit.',
          onRetry: () => ref.invalidate(productProvider(productId)),
        ),
        data: (Product product) => _ProductDetails(product: product),
      ),
    );
  }
}

class _ProductDetails extends StatelessWidget {
  const _ProductDetails({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const .all(16.0),
      children: <Widget>[
        Center(child: ProductTile(category: product.category, size: 160.0)),
        const SizedBox(height: 24.0),
        Row(
          crossAxisAlignment: .start,
          spacing: 16.0,
          children: <Widget>[
            Expanded(child: Text(product.title, style: textTheme.titleLarge)),
            Text(formatPrice(product.price), style: textTheme.titleLarge),
          ],
        ),
        const SizedBox(height: 8.0),
        Text('En stock\u00A0: ${product.stock}'),
        const SizedBox(height: 16.0),
        Text(product.description, style: textTheme.bodyLarge),
        const SizedBox(height: 24.0),
        FilledButton(
          onPressed: () => context.go('/products/${product.id}/order'),
          child: const Text('Commander'),
        ),
      ],
    );
  }
}
