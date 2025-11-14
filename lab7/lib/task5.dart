import 'package:flutter/material.dart';

class ProductGridScreen extends StatelessWidget {
  const ProductGridScreen({super.key});

  
  final List<Map<String, dynamic>> products = const [
    {
      'name': 'Wireless Earbuds',
      'price': '\$99.99',
      'imageUrl': 'https://www.pinterest.com/pin/266486502945819817/',
    },
    {
      'name': 'Striped T-Shirt',
      'price': '\$29.50',
      'imageUrl': 'https://www.pinterest.com/pin/4292562140069026/',
    },
    {
      'name': 'Leather Wallet',
      'price': '\$45.00',
      'imageUrl': 'https://www.pinterest.com/pin/155303887179838686/',
    },
    {
      'name': 'Noise-Cancelling Headphones',
      'price': '\$149.99',
      'imageUrl': 'https://www.pinterest.com/pin/299700550222333577/',
    },
    {
      'name': 'Smart Watch',
      'price': '\$199.99',
      'imageUrl': 'https://www.pinterest.com/pin/4433299629770068/',
    },
    {
      'name': 'Portable Speaker',
      'price': '\$75.00',
      'imageUrl': 'https://www.pinterest.com/pin/297308012917360611/',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        // GridView to display products 
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            crossAxisSpacing: 10.0,
            mainAxisSpacing: 10.0,
            childAspectRatio: 0.7, 
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return _buildProductItem(product);
          },
        ),
      ),
    );
  }

  Widget _buildProductItem(Map<String, dynamic> product) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // Product Image 
            Expanded(
              child: Image.network(
                product['imageUrl'],
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 8),
            // Product Name 
            Text(
              product['name'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            // Product Price 
            Text(
              product['price'],
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}