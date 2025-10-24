import 'package:flutter/material.dart';
import 'product.dart';
import 'product_card.dart';

class CategorySlider extends StatefulWidget {
  final String title;
  final List<Product> products;

  const CategorySlider({super.key, required this.title, required this.products});

  @override
  State<CategorySlider> createState() => _CategorySliderState();
}

class _CategorySliderState extends State<CategorySlider>
    with SingleTickerProviderStateMixin {
  final PageController _controller = PageController(viewportFraction: 0.33);
  int _currentPage = 0;

  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 500));

    _slideAnimation =
        Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
            .animate(CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeInOut,
        ));

    _animationController.forward();
  }

  void _nextPage() {
    if (_currentPage < widget.products.length - 1) {
      _currentPage++;
      _controller.animateToPage(_currentPage,
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _currentPage--;
      _controller.animateToPage(_currentPage,
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            widget.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 250,
          child: Stack(
            children: [
              SlideTransition(
                position: _slideAnimation,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: widget.products.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ProductCard(product: widget.products[index]),
                    );
                  },
                ),
              ),
              Positioned(
                left: 0,
                top: 100,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: _prevPage,
                ),
              ),
              Positioned(
                right: 0,
                top: 100,
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios),
                  onPressed: _nextPage,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
