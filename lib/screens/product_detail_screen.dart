import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  // Receives the product object directly via its constructor
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(product.description, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // --- BASIC NAVIGATION: Pop ---
                // This removes this screen from the "stack of papers"
                Navigator.pop(context);
              },
              child: const Text('Go Back to List'),
            ),
          ],
        ),
      ),
    );
  }
}