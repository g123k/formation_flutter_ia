import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../providers.dart';

class OrderPage extends ConsumerStatefulWidget {
  const OrderPage({super.key, required this.productId});

  final String productId;

  @override
  ConsumerState<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends ConsumerState<OrderPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  int _quantity = 1;
  bool _isSending = false;
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() {
      _isSending = true;
      _error = null;
    });
    try {
      final Response<Map<String, dynamic>> response = await ref
          .read(dioProvider)
          .post<Map<String, dynamic>>(
            '/orders',
            data: <String, dynamic>{
              'product_id': widget.productId,
              'quantity': _quantity,
              'name': _nameController.text,
              'email': _emailController.text,
            },
          );
      if (mounted) {
        context.go('/confirmation/${response.data!['number']}');
      }
    } on DioException {
      if (mounted) {
        setState(() {
          _isSending = false;
          _error = 'Une erreur est survenue';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Commande')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const .all(16.0),
          children: <Widget>[
            Row(
              children: <Widget>[
                const Expanded(child: Text('Quantité')),
                IconButton(
                  key: const ValueKey<String>('quantity_minus'),
                  tooltip: 'Diminuer la quantité',
                  onPressed: _quantity > 1
                      ? () => setState(() => _quantity--)
                      : null,
                  icon: const Icon(Icons.remove),
                ),
                SizedBox(
                  width: 32.0,
                  child: Text(
                    '$_quantity',
                    key: const ValueKey<String>('quantity'),
                    textAlign: .center,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  key: const ValueKey<String>('quantity_plus'),
                  tooltip: 'Augmenter la quantité',
                  onPressed: () => setState(() => _quantity++),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            TextFormField(
              key: const ValueKey<String>('name'),
              controller: _nameController,
              textInputAction: .next,
              decoration: const InputDecoration(
                labelText: 'Nom',
                border: OutlineInputBorder(),
              ),
              validator: (String? value) =>
                  value!.trim().isEmpty ? 'Indiquez votre nom' : null,
            ),
            const SizedBox(height: 16.0),
            TextFormField(
              key: const ValueKey<String>('email'),
              controller: _emailController,
              keyboardType: .emailAddress,
              decoration: const InputDecoration(
                labelText: 'E-mail',
                border: OutlineInputBorder(),
              ),
              validator: (String? value) =>
                  value!.contains('@') ? null : 'Indiquez une adresse valide',
            ),
            const SizedBox(height: 24.0),
            if (_error != null) ...<Widget>[
              Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
              const SizedBox(height: 16.0),
            ],
            FilledButton(
              key: const ValueKey<String>('submit'),
              onPressed: _isSending ? null : _submit,
              child: const Text('Valider'),
            ),
          ],
        ),
      ),
    );
  }
}
