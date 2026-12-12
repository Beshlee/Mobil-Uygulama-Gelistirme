import 'package:flutter/material.dart';

import '../screens/cart_screen.dart';
import '../state/cart.dart';

/// AppBar'daki sepet ikonu; ürün sayısını rozet olarak gösterir.
class CartButton extends StatelessWidget {
  const CartButton({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) => IconButton(
        tooltip: 'Sepet',
        onPressed: () => Navigator.pushNamed(context, CartScreen.routeName),
        icon: Badge(
          isLabelVisible: cart.totalItems > 0,
          label: Text('${cart.totalItems}'),
          child: const Icon(Icons.shopping_cart_outlined),
        ),
      ),
    );
  }
}
