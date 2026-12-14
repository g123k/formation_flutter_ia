import 'package:formation_flutter_ia/products/product.dart';
import 'package:formation_flutter_ia/products/product_repository.dart';

class FakeProductRepository implements ProductRepository {
  FakeProductRepository([List<Product>? seed])
    : _products = seed ?? <Product>[];

  final List<Product> _products;

  /// Thrown by every call while it is set.
  Exception? error;

  @override
  Future<List<Product>> fetchProducts() async {
    _throwIfFailing();
    return _products;
  }

  @override
  Future<Product> fetchProduct(String id) async {
    _throwIfFailing();
    return _products.firstWhere((Product product) => product.id == id);
  }

  void _throwIfFailing() {
    if (error case final Exception error) {
      throw error;
    }
  }
}

const Product keyboard = Product(
  id: '1',
  title: 'Clavier',
  price: 89.9,
  stock: 14,
  category: .computer,
  description: 'Un clavier silencieux.',
);

const Product speaker = Product(
  id: '3',
  title: 'Enceinte',
  price: 59.9,
  stock: 18,
  category: .audio,
  description: 'Une enceinte portable.',
);
