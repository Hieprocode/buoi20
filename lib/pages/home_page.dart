import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/cart_item.dart';
import '../widgets/product_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Product> products = [
    Product(
      name: 'Nike Air Max',
      price: 120,
      imageUrl:
          'https://imgs.search.brave.com/dGqMoMB0WwBp-s_jxzbVzg5wBpJx1fW7X3FacPb0VvQ/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9zdGF0/aWMubmlrZS5jb20v/YS9pbWFnZXMvY19s/aW1pdCx3XzU5Mixm/X2F1dG8vdF9wcm9k/dWN0X3YxLzFjOWYw/Y2IzLWExYzktNGFm/ZS1hNzNmLTU2NWRm/Yzc5MzEwNC9OSUtF/K0FJUitNQVgrUExV/Uy5wbmc',
    ),
    Product(
      name: 'Adidas Ultraboost',
      price: 150,
      imageUrl:
          'https://imgs.search.brave.com/dQ9HRe0341RjMlwmwaXp695Vd9PvuGIKqBDNuuoRsrk/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pbWFn/ZXMuc29sZXJldHJp/ZXZlci5jb20vc2Iv/cHJvZHVjdHMvYWRp/ZGFzX3VsdHJhYm9v/c3RfMV8wX2Nsb3Vk/X3doaXRlX2NvcmVf/YmxhY2tfSlIxOTg3/LTE3NDk5OTY5MjM1/NzYud2VicD93aWR0/aD0zOTImcXVhbGl0/eT03NSZmaXQ9Y29u/dGFpbg',
    ),
    Product(
      name: 'Puma RS-X',
      price: 100,
      imageUrl:
          'https://imgs.search.brave.com/2YOC7ziUevjOti3Kb7-4Lke4hTbJ7Mu8iI0JEE9-h4k/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pbWFn/ZXMucHVtYS5jb20v/aW1hZ2UvdXBsb2Fk/L2ZfYXV0byxxX2F1/dG8sd182MDAsYl9y/Z2I6RkFGQUZBL2ds/b2JhbC8zOTIzMzkv/MjMvc3YwMS9mbmQv/QVJHL2ZtdC9wbmc',
    ),
  ];

  final List<Product> cart = [];

  void addToCart(Product p) {
    setState(() {
      final index = cart.indexWhere((item) => item.name == p.name);
      if (index != -1) {
        cart[index].quantity++;
      } else {
        cart.add(
          Product(
            name: p.name,
            price: p.price,
            imageUrl: p.imageUrl,
            quantity: 1,
          ),
        );
      }
    });
  }

  void removeFromCart(Product p) {
    setState(() {
      final index = cart.indexWhere((item) => item.name == p.name);
      if (index != -1) {
        cart[index].quantity--;
        if (cart[index].quantity <= 0) {
          cart.removeAt(index);
        }
      }
    });
  }

  double get total {
    double total = 0;
    for (var e in cart) {
      total += e.price * e.quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shoe Store', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Giỏ hàng',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: cart.isEmpty
                  ? const Center(child: Text('Chưa có sản phẩm nào'))
                  : ListView.builder(
                      itemCount: cart.length,
                      itemBuilder: (context, index) {
                        return CartItemWidget(
                          product: cart[index],
                          onRemove: () => removeFromCart(cart[index]),
                        );
                      },
                    ),
            ),
            Text(
              'Tổng tiền: ${total.toStringAsFixed(2)} \$',
              style: const TextStyle(
                color: Colors.red,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Danh sách giày',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return ProductItemWidget(
                    product: products[index],
                    onAddToCart: () => addToCart(products[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
