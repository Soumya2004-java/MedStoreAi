import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/medicine.dart';

class CartController extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0, (sum, item) => sum + item.totalPrice);

  void add(Medicine medicine, {int quantity = 1}) {
    final index = _items.indexWhere((item) => item.medicine.id == medicine.id);
    if (index == -1) {
      _items.add(CartItem(medicine: medicine, quantity: quantity));
    } else {
      final existing = _items[index];
      _items[index] = existing.copyWith(quantity: existing.quantity + quantity);
    }
    notifyListeners();
  }

  void update(Medicine medicine, int quantity) {
    final index = _items.indexWhere((item) => item.medicine.id == medicine.id);
    if (index == -1) return;

    if (quantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index] = _items[index].copyWith(quantity: quantity);
    }
    notifyListeners();
  }

  void remove(Medicine medicine) {
    _items.removeWhere((item) => item.medicine.id == medicine.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

class CartScope extends InheritedNotifier<CartController> {
  const CartScope({
    super.key,
    required CartController controller,
    required super.child,
  }) : super(notifier: controller);

  static CartController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'No CartScope found in context');
    return scope!.notifier!;
  }

  static CartController? maybeOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();
    return scope?.notifier;
  }
}
