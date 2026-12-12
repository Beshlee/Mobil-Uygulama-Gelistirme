import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Basit sepet simülasyonu. Değişiklik olduğunda dinleyen widget'ları
/// (ListenableBuilder) bilgilendirir.
class Cart extends ChangeNotifier {
  final Map<int, int> _quantities = {};
  final Map<int, Product> _products = {};

  int get totalItems => _quantities.values.fold(0, (sum, q) => sum + q);

  double get totalPrice => _quantities.entries
      .fold(0, (sum, e) => sum + _products[e.key]!.price * e.value);

  List<Product> get products => _products.values.toList();

  int quantityOf(Product product) => _quantities[product.id] ?? 0;

  void add(Product product) {
    _products[product.id] = product;
    _quantities.update(product.id, (q) => q + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void removeOne(Product product) {
    final q = quantityOf(product);
    if (q <= 1) {
      _quantities.remove(product.id);
      _products.remove(product.id);
    } else {
      _quantities[product.id] = q - 1;
    }
    notifyListeners();
  }

  void clear() {
    _quantities.clear();
    _products.clear();
    notifyListeners();
  }
}
