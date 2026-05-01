class ProductVariant {
  final String colorHex; // e.g. '#4A7C4E'
  final String colorName; // e.g. 'Forest Green'
  final List<String> images; // list of images for this color

  const ProductVariant({
    required this.colorHex,
    required this.colorName,
    required this.images,
  });

  // First image in the list (used for card thumbnail)
  String get mainImage => images.isNotEmpty ? images.first : '';
}

class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String description;
  final double rating;
  final int reviewCount;

  // All color variants – each carries its own photos.
  // The first variant is the default displayed color.
  final List<ProductVariant> variants;

  bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.variants,
    this.rating = 4.5,
    this.reviewCount = 0,
    this.isFavorite = false,
  });

  // Quick access – thumbnail shown on cards (first variant, first image)
  String get thumbnailUrl =>
      variants.isNotEmpty ? variants.first.mainImage : '';

  // All variants as a plain color-hex list (used for color picker)
  List<String> get colorHexes => variants.map((v) => v.colorHex).toList();
}
