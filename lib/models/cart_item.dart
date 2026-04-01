import 'medicine.dart';

class CartItem {
  const CartItem({required this.medicine, required this.quantity});

  final Medicine medicine;
  final int quantity;

  double get totalPrice => medicine.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(medicine: medicine, quantity: quantity ?? this.quantity);
  }
}
