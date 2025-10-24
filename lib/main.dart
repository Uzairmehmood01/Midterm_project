import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'app_theme.dart';

void main() {
  runApp(ProductCatalogApp());
}

class ProductCatalogApp extends StatelessWidget {
  const ProductCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Product Catalog',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
