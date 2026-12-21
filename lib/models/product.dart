class Product {
  final int id;
  final String category;
  final String categoryKz;
  final String nameKz;
  final String nameRu;
  final int price;
  final int? priceL;
  final String emoji;
  final String? imagePath;
  final int stars;
  final String? badge; // 'top', 'new', 'hit'
  final String temp; // 'cold', 'both'
  final bool noOptions;

  const Product({
    required this.id,
    required this.category,
    required this.categoryKz,
    required this.nameKz,
    required this.nameRu,
    required this.price,
    this.priceL,
    required this.emoji,
    this.imagePath,
    this.stars = 0,
    this.badge,
    this.temp = 'cold',
    this.noOptions = false,
  });

  String get formattedPrice =>
      priceL != null ? 'KZT $price/$priceL' : 'KZT $price';
}
