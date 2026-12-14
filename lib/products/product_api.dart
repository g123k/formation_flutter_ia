import 'package:dio/dio.dart';

import 'product_dto.dart';

class ProductApi {
  ProductApi(this._dio);

  final Dio _dio;

  Future<List<ProductDto>> getProducts() async {
    final Response<List<dynamic>> response = await _dio.get<List<dynamic>>(
      '/products',
    );
    return response.data!
        .cast<Map<String, dynamic>>()
        .map(ProductDto.fromJson)
        .toList();
  }

  Future<ProductDto> getProduct(String id) async {
    final Response<Map<String, dynamic>> response = await _dio
        .get<Map<String, dynamic>>('/products/$id');
    return ProductDto.fromJson(response.data!);
  }
}
