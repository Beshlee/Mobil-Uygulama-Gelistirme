import 'package:flutter/material.dart';

import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'state/cart.dart';

void main() {
  runApp(MiniKatalogApp(cart: Cart()));
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key, required this.cart});

  /// Uygulama genelinde paylaşılan sepet (basit state yönetimi).
  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        scaffoldBackgroundColor: const Color(0xFFF7F7F5),
        appBarTheme: const AppBarTheme(centerTitle: false),
        cardTheme: const CardThemeData(elevation: 0, margin: EdgeInsets.zero),
      ),
      initialRoute: HomeScreen.routeName,
      // Named Routes + Route Arguments
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case HomeScreen.routeName:
            return MaterialPageRoute(builder: (_) => HomeScreen(cart: cart));
          case ProductDetailScreen.routeName:
            final product = settings.arguments as Product;
            return MaterialPageRoute(
              builder: (_) => ProductDetailScreen(product: product, cart: cart),
            );
          case CartScreen.routeName:
            return MaterialPageRoute(builder: (_) => CartScreen(cart: cart));
        }
        return null;
      },
    );
  }
}
