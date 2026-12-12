import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürün verilerini assets/data/products.json dosyasından okur.
/// Gerçek bir API çağrısını simüle etmek için kısa bir gecikme eklenmiştir.
class ProductRepository {
  static const _path = 'assets/data/products.json';

  Future<List<Product>> fetchProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final raw = await rootBundle.loadString(_path);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['products'] as List<dynamic>;
    return list
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
