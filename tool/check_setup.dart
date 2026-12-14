import 'dart:convert';
import 'dart:io';

/// Says whether this machine is ready for the workshops:
///
///     dart run tool/check_setup.dart
Future<void> main() async {
  // Without Flutter, the other checks would only blame something else.
  bool isReady = await _checkFlutter();
  if (isReady) {
    isReady = await _checkPackages();
    isReady = await _checkDevices() && isReady;
  }

  stdout.writeln();
  if (!isReady) {
    stdout.writeln('Pas encore prêt\u00A0: corrigez les lignes [non].');
    exitCode = 1;
  } else {
    stdout.writeln('Tout est prêt.');
  }
}

Future<bool> _checkFlutter() async {
  final ProcessResult? result = await _flutter(<String>[
    '--version',
    '--machine',
  ]);
  final Object? version = _json(result, '{');
  if (version is! Map<String, dynamic>) {
    return _report(false, 'Flutter est introuvable.', <String>[
      'Installez-le, puis ajoutez-le au PATH\u00A0: '
          'https://docs.flutter.dev/get-started',
    ]);
  }

  final String name = version['frameworkVersion'] as String;
  final List<int?> numbers = name
      .split(RegExp('[.-]'))
      .map(int.tryParse)
      .toList();
  final int major = numbers.first ?? 0;
  final int minor = numbers.elementAtOrNull(1) ?? 0;
  if (major < 3 || (major == 3 && minor < 50)) {
    return _report(false, 'Flutter $name est trop ancien.', <String>[
      'Il faut la version 3.50, ou une plus récente\u00A0: flutter upgrade',
    ]);
  }
  return _report(true, 'Flutter $name');
}

/// Offline, so that it only passes once everything is on the machine.
Future<bool> _checkPackages() async {
  final ProcessResult? result = await _flutter(<String>[
    'pub',
    'get',
    '--offline',
    '--enforce-lockfile',
  ]);
  if (result?.exitCode != 0) {
    return _report(false, 'Il manque des packages.', <String>[
      'Avec du réseau, lancez\u00A0: flutter pub get',
    ]);
  }
  return _report(true, 'Les packages sont installés, même hors ligne');
}

/// A phone does not count: Flocon cannot connect from one.
Future<bool> _checkDevices() async {
  final Object? devices = _json(
    await _flutter(<String>['devices', '--machine']),
    '[',
  );
  final List<String> commands = <String>[];
  bool hasEmulator = false;
  for (final Object? device
      in devices is List<dynamic> ? devices : <dynamic>[]) {
    if (device case <String, dynamic>{
      'isSupported': true,
      'name': final String name,
      'id': final String id,
      'emulator': final bool isEmulator,
      'targetPlatform': final String platform,
    }) {
      final bool isBrowser = platform == 'web-javascript';
      if (!isEmulator && !isBrowser) {
        continue;
      }
      hasEmulator |= isEmulator;
      commands.add(
        '$name\u00A0: flutter run -d $id'
        '${isBrowser ? ' --no-web-resources-cdn' : ''}'
        ' --vmservice-out-file=.dart_tool/vmservice.txt',
      );
    }
  }

  if (commands.isEmpty) {
    return _report(false, 'Ni émulateur démarré, ni Chrome.', <String>[
      'Démarrez un émulateur, ou installez Chrome.',
    ]);
  }
  return _report(true, hasEmulator ? 'Un émulateur' : 'Un navigateur', <String>[
    ...commands,
    if (!hasEmulator)
      'Aucun émulateur démarré\u00A0: Marionette marche aussi dans Chrome, '
          'pas Flocon.',
  ]);
}

bool _report(
  bool isOk,
  String message, [
  List<String> details = const <String>[],
]) {
  stdout.writeln('${isOk ? '[ok] ' : '[non]'} $message');
  for (final String detail in details) {
    stdout.writeln('      $detail');
  }
  return isOk;
}

/// Null when Flutter could not even start.
Future<ProcessResult?> _flutter(List<String> arguments) async {
  try {
    return await Process.run(
      'flutter',
      arguments,
      // On Windows, the command is flutter.bat.
      runInShell: true,
      stdoutEncoding: utf8,
    );
  } on ProcessException {
    return null;
  }
}

/// The JSON that [result] holds, which may follow a notice from Flutter.
Object? _json(ProcessResult? result, String opening) {
  final String output = result?.stdout as String? ?? '';
  final int start = output.indexOf(opening);
  if (start < 0) {
    return null;
  }
  try {
    return jsonDecode(output.substring(start));
  } on FormatException {
    return null;
  }
}
