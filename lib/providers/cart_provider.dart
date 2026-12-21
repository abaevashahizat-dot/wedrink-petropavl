import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  String _deliveryMode = 'pickup'; // 'pickup' | 'delivery'
  String _deliveryAddress = '';

  List<CartItem> get items => List.unmodifiable(_items);
  String get deliveryMode => _deliveryMode;
  String get deliveryAddress => _deliveryAddress;

  int get totalCount => _items.fold(0, (sum, i) => sum + i.quantity);
  int get subtotal => _items.fold(0, (sum, i) => sum + i.totalPrice);
  int get deliveryFee =>
      (_deliveryMode == 'delivery' && subtotal > 0 && subtotal < 3000)
      ? 600
      : 0;
  int get total => subtotal + deliveryFee;

  void setDeliveryMode(String mode) {
    _deliveryMode = mode;
    notifyListeners();
  }

  void setDeliveryAddress(String address) {
    _deliveryAddress = address;
    notifyListeners();
  }

  void addItem(
    Product product, {
    String size = 'M',
    String sugar = '100%',
    String ice = 'Обычный',
  }) {
    final existingIndex = _items.indexWhere(
      (i) =>
          i.product.id == product.id &&
          i.size == size &&
          i.sugar == sugar &&
          i.ice == ice,
    );

    if (existingIndex != -1) {
      _items[existingIndex].quantity += 1;
    } else {
      _items.add(
        CartItem(
          uid: '${DateTime.now().microsecondsSinceEpoch}',
          product: product,
          size: size,
          sugar: sugar,
          ice: ice,
        ),
      );
    }
    notifyListeners();
  }

  void changeQuantity(String uid, int delta) {
    final index = _items.indexWhere((i) => i.uid == uid);
    if (index == -1) return;
    _items[index].quantity += delta;
    if (_items[index].quantity <= 0) {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
