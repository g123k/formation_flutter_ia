import 'package:dio/dio.dart';
import 'package:flocon/flocon.dart';
import 'package:flocon_dio/flocon_dio.dart';
import 'package:flutter/foundation.dart';
import 'package:marionette_flutter/marionette_flutter.dart';
import 'package:marionette_material/marionette_material.dart';

/// Lets an agent see and drive the app, and read its network calls.
///
/// It installs Marionette's binding: call it before any other one exists, and
/// only under `kDebugMode`, as it logs every request with its body.
Future<void> startDebugTools(Dio dio) async {
  final PrintLogCollector logs = PrintLogCollector();
  MarionetteBinding.ensureInitialized(
    MarionetteConfiguration(logCollector: logs).withMaterialUi(),
  );

  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    logs.addLog(details.toString());
  };

  dio.interceptors.add(
    LogInterceptor(
      request: false,
      requestHeader: false,
      requestBody: true,
      responseBody: true,
      logPrint: (Object line) {
        debugPrint('$line');
        logs.addLog('$line');
      },
    ),
  );

  // Flocon has no web support.
  if (kIsWeb) {
    return;
  }
  final String? computer = switch (defaultTargetPlatform) {
    TargetPlatform.android => '10.0.2.2',
    TargetPlatform.iOS => 'localhost',
    _ => null,
  };
  if (computer != null) {
    await startFlocon((FloconSetup flocon) => flocon.connect(host: computer));
    dio.withFlocon();
  }
}
