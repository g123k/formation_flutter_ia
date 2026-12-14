String formatPrice(double price) =>
    '${price.toStringAsFixed(2).replaceAll('.', ',')}\u00A0€';
