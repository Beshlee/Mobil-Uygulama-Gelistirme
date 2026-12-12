/// Ürün model sınıfı. JSON verisinden nesne üretir (fromJson)
/// ve nesneyi tekrar JSON'a çevirir (toJson).
class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double rating;
  final int stock;

  /// Ürün görselinde kullanılacak ikonun anahtarı (ör. "watch", "book").
  final String icon;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    this.icon = '',
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? 'Diğer',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: json['stock'] as int? ?? 0,
      icon: json['icon'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category,
        'price': price,
        'rating': rating,
        'stock': stock,
        'icon': icon,
      };

  String get formattedPrice => '${price.toStringAsFixed(2).replaceAll('.', ',')} ₺';
}
