import 'package:flutter/material.dart';
import 'product.dart';
import 'category_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> phones = [
      for (int i = 1; i <= 9; i++)
        Product(
          name: "Phone $i",
          price: 449 + (i * 50),
          images: ["assets/phones/p$i.jpg"],
          description: "Phone $i",
        ),
    ];

    final List<Product> tripods = [
      for (int i = 1; i <= 9; i++)
        Product(
          name: "Tripod $i",
          price: 50 + i * 5,
          images: ["assets/tripod/t$i.jpg"],
          description: "Tripod $i",
        ),
    ];

    final List<Product> speakers = [
      for (int i = 1; i <= 9; i++)
        Product(
          name: "Speaker $i",
          price: 100 + i * 10,
          images: ["assets/speaker/s$i.jpg"],
          description: "Speaker $i",
        ),
    ];

    final List<Product> headphones = [
      for (int i = 1; i <= 9; i++)
        Product(
          name: "Headphone $i",
          price: 80 + i * 10,
          images: ["assets/headphones/h$i.jpg"],
          description: "Headphone $i",
        ),
    ];

    final List<Product> smartwatches = [
      for (int i = 1; i <= 9; i++)
        Product(
          name: "Smartwatch $i",
          price: 150 + i * 15,
          images: ["assets/smartwatch/w$i.jpg"],
          description: "Smartwatch $i",
        ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Product Catalog")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CategorySlider(title: "Smartphones", products: phones),
            CategorySlider(title: "Tripods", products: tripods),
            CategorySlider(title: "Speakers", products: speakers),
            CategorySlider(title: "Headphones", products: headphones),
            CategorySlider(title: "Smartwatches", products: smartwatches),
          ],
        ),
      ),
    );
  }
}
