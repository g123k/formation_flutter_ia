import 'package:material_ui/material_ui.dart';

import 'product.dart';

/// A product's picture: an icon on a coloured tile.
class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.category, this.size = 56.0});

  final ProductCategory category;
  final double size;

  @override
  Widget build(BuildContext context) {
    final (IconData icon, Color color) = switch (category) {
      ProductCategory.audio => (Icons.headphones, const Color(0xFF8E24AA)),
      ProductCategory.computer => (Icons.computer, const Color(0xFF1565C0)),
      ProductCategory.home => (Icons.light, const Color(0xFFB75000)),
      ProductCategory.photo => (Icons.photo_camera, const Color(0xFF00796B)),
    };

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: .circular(size / 5),
      ),
      child: Icon(icon, color: Colors.white, size: size / 2),
    );
  }
}
