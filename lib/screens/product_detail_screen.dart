import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_image.dart';

/// Ürün detay sayfası. Ürün, Route Arguments ile ana sayfadan gelir.
class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product, required this.cart});

  static const routeName = '/product';
  final Product product;
  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.category),
        actions: [CartButton(cart: cart), const SizedBox(width: 8)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 1.3,
              child: Hero(
                tag: 'product-${product.id}',
                child: ProductImage(category: product.category, icon: product.icon, iconSize: 96),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(product.title, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
              const SizedBox(width: 4),
              Text(product.rating.toStringAsFixed(1)),
              const SizedBox(width: 16),
              Icon(Icons.inventory_2_outlined, size: 18, color: Colors.grey.shade600),
              const SizedBox(width: 4),
              Text(product.stock > 0 ? 'Stokta ${product.stock} adet' : 'Stokta yok'),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            product.formattedPrice,
            style: theme.textTheme.headlineMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text('Ürün Açıklaması', style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(product.description, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5)),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListenableBuilder(
            listenable: cart,
            builder: (context, _) {
              final inCart = cart.quantityOf(product);
              return FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                onPressed: product.stock == 0
                    ? null
                    : () {
                        cart.add(product);
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(const SnackBar(
                            content: Text('Sepete eklendi'),
                            duration: Duration(seconds: 1),
                          ));
                      },
                icon: const Icon(Icons.add_shopping_cart_rounded),
                label: Text(inCart > 0 ? 'Sepete Ekle (sepette $inCart)' : 'Sepete Ekle'),
              );
            },
          ),
        ),
      ),
    );
  }
}
