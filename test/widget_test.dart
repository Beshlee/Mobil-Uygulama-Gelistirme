import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/state/cart.dart';

void main() {
  const product = Product(
    id: 1,
    title: 'Test Ürünü',
    description: 'Açıklama',
    category: 'Kitap',
    price: 100,
    rating: 4.5,
    stock: 3,
  );

  test('Product fromJson / toJson', () {
    final copy = Product.fromJson(product.toJson());
    expect(copy.title, product.title);
    expect(copy.price, 100.0);
  });

  test('Sepete ekleme ve çıkarma toplamı günceller', () {
    final cart = Cart()
      ..add(product)
      ..add(product);
    expect(cart.totalItems, 2);
    expect(cart.totalPrice, 200);
    cart.removeOne(product);
    expect(cart.totalItems, 1);
  });
}
