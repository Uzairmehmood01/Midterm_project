import 'package:flutter/material.dart';
import 'product.dart';
import 'image_carousel.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Column(
        children: [
          Expanded(child: ImageCarousel(images: product.images)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(product.name,
                    style: Theme.of(context).textTheme.headlineMedium),
                Text("\$${product.price.toStringAsFixed(2)}",
                    style: const TextStyle(
                        color: Colors.grey, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text(product.description),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
