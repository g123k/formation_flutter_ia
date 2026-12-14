import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Answers every request with [status], and keeps the last body it received.
class FakeOrdersAdapter implements HttpClientAdapter {
  FakeOrdersAdapter({this.status = 201});

  final int status;

  Object? lastBody;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastBody = jsonDecode(await utf8.decodeStream(requestStream!));
    return ResponseBody.fromString(
      '{"number": "CMD-1001"}',
      status,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
