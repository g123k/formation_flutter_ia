enum ProductCategory { audio, computer, home, photo }

class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.stock,
    required this.category,
    required this.description,
  });

  final String id;
  final String title;
  final double price;
  final int stock;
  final ProductCategory category;
  final String description;
}
