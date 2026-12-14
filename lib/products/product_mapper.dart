import 'product.dart';
import 'product_dto.dart';

extension ProductMapper on ProductDto {
  Product toDomain() => Product(
    id: id,
    title: name,
    price: priceCents / 100,
    stock: stock,
    category: ProductCategory.values.byName(category),
    description: description,
  );
}
