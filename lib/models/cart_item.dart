/// Simple data class representing a single item in the POS cart.
/// Used only for UI display – no persistence or business logic.
class CartItem {
  final String name;
  final int quantity;
  final double unitPrice;
  final double discount; // percentage 0-100

  const CartItem({
    required this.name,
    required this.quantity,
    required this.unitPrice,
    this.discount = 0.0,
  });

  /// Line total after discount.
  double get lineTotal {
    final gross = quantity * unitPrice;
    return gross - (gross * discount / 100.0);
  }
}
