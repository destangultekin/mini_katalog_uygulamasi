import 'package:flutter/material.dart';
import 'data/mock_catalog_data.dart';
import 'models/product.dart';
import 'screens/catalog_home_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniCatalogApp());
}

class MiniCatalogApp extends StatelessWidget {
  const MiniCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = MockCatalogData.loadProducts();

    return MaterialApp(
      title: 'Mini Katalog Uygulaması',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: CatalogHomeScreen(products: products),
      routes: {
        ProductDetailScreen.routeName: (context) => const ProductDetailScreen(),
      },
    );
  }
}