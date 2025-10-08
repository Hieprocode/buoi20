import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductItemWidget extends StatelessWidget {
  final Product product;
  final VoidCallback onAddToCart;

  const ProductItemWidget({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.all(8),
      child: Column(
        children: [
          Image.network(product.imageUrl, height: 80, fit: BoxFit.cover),
          Text(product.name),
          Text('${product.price} \$'),
          ElevatedButton(
            onPressed: onAddToCart,
            child: const Text('Thêm vào giỏ'),
          ),
        ],
      ),
    );
  }
}
