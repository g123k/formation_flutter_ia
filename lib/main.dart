import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'debug_tools.dart';
import 'providers.dart';

Future<void> main() async {
  final Dio dio = createDio();
  if (kDebugMode) {
    await startDebugTools(dio);
  }

  runApp(
    ProviderScope(
      // By default, Riverpod sends a failed request up to 10 more times.
      retry: (_, _) => null,
      overrides: <Override>[dioProvider.overrideWithValue(dio)],
      child: const FormationApp(),
    ),
  );
}
