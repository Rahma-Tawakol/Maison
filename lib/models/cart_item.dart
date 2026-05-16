import 'product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  // Calculates the subtotal for this specific item.
  double get totalPrice => product.price * quantity;
}
