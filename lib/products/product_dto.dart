class ProductDto {
  const ProductDto({
    required this.id,
    required this.name,
    required this.priceCents,
    required this.stock,
    required this.category,
    required this.description,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: json['id'] as String,
      name: json['name'] as String,
      priceCents: json['price_cents'] as int,
      stock: json['stock'] as int,
      category: json['category'] as String,
      description: json['description'] as String,
    );
  }

  final String id;
  final String name;
  final int priceCents;
  final int stock;
  final String category;
  final String description;
}
