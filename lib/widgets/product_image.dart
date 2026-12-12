import 'package:flutter/material.dart';

/// Ürün görseli: kategori rengiyle degrade zemin üzerinde ürüne özel ikon.
/// (Ek paket kullanılmadığı ve ürün fotoğrafları yerel tutulmadığı için
/// her ürün için tutarlı bir görsel üretilir.)
class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.category,
    this.icon = '',
    this.iconSize = 48,
  });

  final String category;
  final String icon;
  final double iconSize;

  /// Kategori -> (varsayılan ikon, renk)
  static const _categories = <String, (IconData, Color)>{
    'Elektronik': (Icons.devices_rounded, Color(0xFF2563EB)),
    'Giyim': (Icons.checkroom_rounded, Color(0xFFDB2777)),
    'Kitap': (Icons.menu_book_rounded, Color(0xFFB45309)),
    'Kozmetik': (Icons.spa_rounded, Color(0xFF7C3AED)),
    'Ev ve Yaşam': (Icons.chair_rounded, Color(0xFF0F766E)),
  };

  /// JSON'daki "icon" anahtarı -> ikon
  static const _icons = <String, IconData>{
    'headphones': Icons.headphones_rounded,
    'watch': Icons.watch_rounded,
    'speaker': Icons.speaker_rounded,
    'jeans': Icons.checkroom_rounded,
    'sweater': Icons.dry_cleaning_rounded,
    'shoe': Icons.directions_run_rounded,
    'book': Icons.menu_book_rounded,
    'history': Icons.auto_stories_rounded,
    'cream': Icons.spa_rounded,
    'perfume': Icons.local_florist_rounded,
    'coffee': Icons.coffee_maker_rounded,
    'bed': Icons.bed_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final (fallback, color) = _categories[category] ?? (Icons.shopping_bag_rounded, Colors.grey);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withValues(alpha: 0.12), color.withValues(alpha: 0.28)],
        ),
      ),
      alignment: Alignment.center,
      child: Icon(_icons[icon] ?? fallback, size: iconSize, color: color),
    );
  }
}
