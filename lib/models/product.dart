// Represents a specific color variant of a product.
// Each variant has its own set of images and color metadata.
class ProductVariant {
  final int colorValue;   // Hex color value (e.g., 0xFF4A7C4E).
  final String colorName; // Human-readable color name (e.g., 'Forest Green').
  final List<String> images; // List of image URLs specifically for this color.

  const ProductVariant({
    required this.colorValue,
    required this.colorName,
    required this.images,
  });

  // Returns the primary image for this variant.
  String get mainImage => images.isNotEmpty ? images.first : '';
}

// The Data model for a furniture item in the catalog.
class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String description;
  final double rating;
  final int reviewCount;

  // A list of available color variations for this product.
  // The first variant in the list is treated as the default.
  final List<ProductVariant> variants;

  // Track if this item is in the user's wishlist.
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

  // Getter for the main thumbnail shown on list/grid cards.
  String get thumbnailUrl =>
      variants.isNotEmpty ? variants.first.mainImage : '';

  // Returns a list of all hex color values available for this product.
  List<int> get colors => variants.map((v) => v.colorValue).toList();
}

