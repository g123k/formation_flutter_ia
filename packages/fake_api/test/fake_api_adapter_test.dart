import 'package:dio/dio.dart';
import 'package:fake_api/fake_api.dart';
import 'package:test/test.dart';

void main() {
  late Dio dio;

  setUp(() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.example.com',
        validateStatus: (int? status) => true,
      ),
    )..httpClientAdapter = FakeApiAdapter(latency: .zero);
  });

  const Map<String, Object> validOrder = <String, Object>{
    'product_id': '1',
    'quantity': 2,
    'name': 'Ada Lovelace',
    'email': 'ada@example.com',
  };

  test('GET /products returns six products', () async {
    final Response<List<dynamic>> response = await dio.get<List<dynamic>>(
      '/products',
    );

    expect(response.statusCode, 200);
    expect(response.data, hasLength(6));
  });

  test('GET /products/:id returns one product', () async {
    final Response<Map<String, dynamic>> response = await dio
        .get<Map<String, dynamic>>('/products/4');

    expect(response.statusCode, 200);
    expect(response.data?['id'], '4');
    expect(response.data?['price_cents'], isA<int>());
  });

  test('GET /products/:id answers 404 for an unknown product', () async {
    expect((await dio.get<Object>('/products/99')).statusCode, 404);
  });

  test('an unknown path answers 404', () async {
    expect((await dio.get<Object>('/cart')).statusCode, 404);
  });

  test('POST /orders answers 201, with a new number each time', () async {
    final Response<Map<String, dynamic>> first = await dio
        .post<Map<String, dynamic>>('/orders', data: validOrder);
    final Response<Map<String, dynamic>> second = await dio
        .post<Map<String, dynamic>>('/orders', data: validOrder);

    expect(first.statusCode, 201);
    expect(first.data, <String, dynamic>{'number': 'CMD-1001'});
    expect(second.data, <String, dynamic>{'number': 'CMD-1002'});
  });

  for (final (String field, Object? value) in <(String, Object?)>[
    ('product_id', null),
    ('product_id', '99'),
    ('quantity', null),
    ('quantity', 0),
    ('quantity', 'deux'),
    ('quantity', 1000),
    ('name', ''),
    ('email', null),
    ('email', 'ada'),
  ]) {
    test('POST /orders rejects $field: $value with a 422', () async {
      final Response<Map<String, dynamic>> response = await dio
          .post<Map<String, dynamic>>(
            '/orders',
            data: <String, Object?>{...validOrder, field: value},
          );

      expect(response.statusCode, 422);
      expect(response.data?['field'], field);
    });
  }

  test('a 422 says what is wrong', () async {
    final Response<Map<String, dynamic>> response = await dio
        .post<Map<String, dynamic>>(
          '/orders',
          data: <String, Object?>{...validOrder}..remove('email'),
        );

    expect(response.data, <String, dynamic>{
      'error': 'invalid_field',
      'field': 'email',
      'message': 'email is required',
    });
  });

  for (final String body in <String>['pas du JSON', '[]']) {
    test('POST /orders rejects the body "$body" with a 400', () async {
      final Response<Object> response = await dio.post<Object>(
        '/orders',
        data: body,
      );

      expect(response.statusCode, 400);
    });
  }
}
