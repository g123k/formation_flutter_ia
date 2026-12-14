import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'router.dart';

class FormationApp extends StatefulWidget {
  const FormationApp({super.key, this.initialLocation = '/'});

  final String initialLocation;

  @override
  State<FormationApp> createState() => _FormationAppState();
}

class _FormationAppState extends State<FormationApp> {
  late final GoRouter _router = createRouter(
    initialLocation: widget.initialLocation,
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Formation Flutter IA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color(0xFF0553B1)),
        fontFamily: 'Roboto',
      ),
      routerConfig: _router,
      builder: phoneWidth,
    );
  }
}

/// Keeps the app as wide as a phone, in a browser too.
Widget phoneWidth(BuildContext context, Widget? child) {
  return ColoredBox(
    color: Theme.of(context).colorScheme.surfaceContainerHighest,
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420.0),
        child: child,
      ),
    ),
  );
}
