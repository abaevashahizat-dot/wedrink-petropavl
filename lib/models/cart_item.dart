import 'product.dart';

class CartItem {
  final String uid;
  final Product product;
  final String size; // 'M' | 'L'
  final String sugar; // '0%' | '50%' | '100%'
  final String ice; // 'Без льда' | 'Мало' | 'Обычный'
  int quantity;

  CartItem({
    required this.uid,
    required this.product,
    this.size = 'M',
    this.sugar = '100%',
    this.ice = 'Обычный',
    this.quantity = 1,
  });

  int get unitPrice =>
      (size == 'L' && product.priceL != null) ? product.priceL! : product.price;

  int get totalPrice => unitPrice * quantity;

  String get optionsText {
    if (product.noOptions) return 'Стандарт';
    final sizePart = product.priceL != null ? '$size, ' : '';
    return '${sizePart}сахар $sugar, лёд: $ice';
  }

  Map<String, dynamic> toJson() => {
    'id': product.id,
    'name': product.nameRu,
    'size': size,
    'sugar': sugar,
    'ice': ice,
    'unitPrice': unitPrice,
    'quantity': quantity,
    'totalPrice': totalPrice,
  };
}
