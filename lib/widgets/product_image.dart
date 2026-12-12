import 'package:flutter/material.dart';

/// Kategoriye göre renk ve ikon ile ürün görseli.
/// (Ek paket kullanılmadığı ve ürün görselleri yerel tutulmadığı için
/// her kategori için tutarlı bir görsel üretilir.)
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.category, this.iconSize = 48});

  final String category;
  final double iconSize;

  static const _styles = <String, (IconData, Color)>{
    'Elektronik': (Icons.headphones_rounded, Color(0xFF2563EB)),
    'Giyim': (Icons.checkroom_rounded, Color(0xFFDB2777)),
    'Kitap': (Icons.menu_book_rounded, Color(0xFFB45309)),
    'Kozmetik': (Icons.spa_rounded, Color(0xFF7C3AED)),
    'Ev ve Yaşam': (Icons.chair_rounded, Color(0xFF0F766E)),
  };

  @override
  Widget build(BuildContext context) {
    final (icon, color) = _styles[category] ?? (Icons.shopping_bag_rounded, Colors.grey);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withValues(alpha: 0.12), color.withValues(alpha: 0.28)],
        ),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: iconSize, color: color),
    );
  }
}
