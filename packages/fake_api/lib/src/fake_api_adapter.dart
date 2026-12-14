import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'products.dart';

/// The shop's server, in memory: set it as a Dio's `httpClientAdapter`, and
/// everything above it behaves as with a real server.
class FakeApiAdapter implements HttpClientAdapter {
  FakeApiAdapter({this.latency = const Duration(milliseconds: 300)});

  /// How long each answer takes.
  final Duration latency;

  int _orderCount = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final String body = requestStream == null
        ? ''
        : await utf8.decodeStream(requestStream);
    await Future<void>.delayed(latency);

    return switch ((options.method, options.uri.pathSegments)) {
      ('GET', <String>['products']) => _json(200, products),
      ('GET', <String>['products', final String id]) => _product(id),
      ('POST', <String>['orders']) => _order(body),
      _ => _json(404, <String, Object>{'error': 'not_found'}),
    };
  }

  @override
  void close({bool force = false}) {}

  ResponseBody _product(String id) {
    final Map<String, Object>? product = _find(id);
    return product == null
        ? _json(404, <String, Object>{'error': 'not_found'})
        : _json(200, product);
  }

  ResponseBody _order(String body) {
    final Object? order;
    try {
      order = jsonDecode(body);
    } on FormatException {
      return _json(400, <String, Object>{'error': 'invalid_json'});
    }
    if (order is! Map<String, dynamic>) {
      return _json(400, <String, Object>{'error': 'invalid_json'});
    }

    for (final String field in <String>[
      'product_id',
      'quantity',
      'name',
      'email',
    ]) {
      if (order[field] == null || order[field] == '') {
        return _invalid(field, 'is required');
      }
    }
    final Map<String, Object>? product = _find(order['product_id']);
    if (product == null) {
      return _invalid('product_id', 'is unknown');
    }
    final Object? quantity = order['quantity'];
    if (quantity is! int || quantity < 1) {
      return _invalid('quantity', 'must be a positive integer');
    }
    if (quantity > (product['stock']! as int)) {
      return _invalid('quantity', 'exceeds the stock');
    }
    if (!order['email'].toString().contains('@')) {
      return _invalid('email', 'is not an e-mail address');
    }

    _orderCount++;
    return _json(201, <String, Object>{'number': 'CMD-${1000 + _orderCount}'});
  }

  Map<String, Object>? _find(Object? id) => products
      .where((Map<String, Object> product) => product['id'] == id)
      .firstOrNull;

  ResponseBody _invalid(String field, String reason) =>
      _json(422, <String, Object>{
        'error': 'invalid_field',
        'field': field,
        'message': '$field $reason',
      });

  // Without this content type, Dio leaves the body as a string.
  ResponseBody _json(int status, Object body) => ResponseBody.fromString(
    jsonEncode(body),
    status,
    headers: <String, List<String>>{
      Headers.contentTypeHeader: <String>['application/json; charset=utf-8'],
    },
  );
}
