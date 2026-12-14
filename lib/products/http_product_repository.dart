import 'product.dart';
import 'product_api.dart';
import 'product_dto.dart';
import 'product_mapper.dart';
import 'product_repository.dart';

class HttpProductRepository implements ProductRepository {
  HttpProductRepository(this._api);

  final ProductApi _api;

  @override
  Future<List<Product>> fetchProducts() async {
    final List<ProductDto> dtos = await _api.getProducts();
    return dtos.map((ProductDto dto) => dto.toDomain()).toList();
  }

  @override
  Future<Product> fetchProduct(String id) async {
    final ProductDto dto = await _api.getProduct(id);
    return dto.toDomain();
  }
}
