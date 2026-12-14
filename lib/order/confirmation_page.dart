import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ConfirmationPage extends StatelessWidget {
  const ConfirmationPage({super.key, required this.number});

  final String number;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirmation'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisSize: .min,
          spacing: 16.0,
          children: <Widget>[
            const Icon(
              Icons.check_circle,
              size: 64.0,
              color: Color(0xFF2E7D32),
            ),
            Text('Commande enregistrée', style: textTheme.titleLarge),
            Text(number, style: textTheme.headlineMedium),
            FilledButton(
              onPressed: () => context.go('/'),
              child: const Text('Retour aux produits'),
            ),
          ],
        ),
      ),
    );
  }
}
