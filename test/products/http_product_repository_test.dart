import 'package:dio/dio.dart';
import 'package:fake_api/fake_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formation_flutter_ia/products/http_product_repository.dart';
import 'package:formation_flutter_ia/products/product.dart';
import 'package:formation_flutter_ia/products/product_api.dart';

void main() {
  late HttpProductRepository repository;

  setUp(() {
    final Dio dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'))
      ..httpClientAdapter = FakeApiAdapter(latency: .zero);
    repository = HttpProductRepository(ProductApi(dio));
  });

  test('turns every product of the API into a domain product', () async {
    expect(await repository.fetchProducts(), hasLength(6));
  });

  test('converts the name and the price in cents', () async {
    final Product product = await repository.fetchProduct('1');

    expect(product.title, 'Clavier mécanique');
    expect(product.price, 89.9);
    expect(product.category, ProductCategory.computer);
  });

  test('fails for an unknown product', () {
    expect(repository.fetchProduct('99'), throwsA(isA<DioException>()));
  });
}
