import 'package:dio/dio.dart';
import 'package:fake_api/fake_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'products/http_product_repository.dart';
import 'products/product_api.dart';
import 'products/product_repository.dart';

Dio createDio() =>
    Dio(BaseOptions(baseUrl: 'https://api.formation-flutter.example'))
      ..httpClientAdapter = FakeApiAdapter();

final Provider<Dio> dioProvider = Provider<Dio>((Ref ref) => createDio());

final Provider<ProductApi> productApiProvider = Provider<ProductApi>(
  (Ref ref) => ProductApi(ref.watch(dioProvider)),
);

final Provider<ProductRepository> productRepositoryProvider =
    Provider<ProductRepository>(
      (Ref ref) => HttpProductRepository(ref.watch(productApiProvider)),
    );
