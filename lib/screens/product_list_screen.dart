import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/user.dart';
import '../routes.dart'; // Import route constants
import 'product_detail_screen.dart'; // For imperative push

class ProductListScreen extends StatelessWidget {
  ProductListScreen({super.key});

  // Dummy data for our list
  final List<Product> products = [
    Product(id: 1, name: 'Flutter T-Shirt', description: 'A high-quality cotton t-shirt.'),
    Product(id: 2, name: 'Flutter Mug', description: 'Keeps your coffee warm.'),
  ];

  // Dummy user to pass to the profile screen
  final User currentUser = User(name: 'Demo User', age: 25);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product List (Home)'),
      ),
      // A drawer for global navigation (as mentioned in your notes)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: const Text('App Navigation', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                // Close the drawer and go to home
                Navigator.popAndPushNamed(context, productListRoute);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                // --- NAMED ROUTE WITH ARGUMENTS ---
                Navigator.pop(context); // Close drawer first
                Navigator.pushNamed(
                  context,
                  profileRoute,
                  arguments: currentUser, // Pass the User object
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                // --- SIMPLE NAMED ROUTE ---
                Navigator.pop(context); // Close drawer
                Navigator.pushNamed(context, settingsRoute);
              },
            ),
             ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About Us (URLs)'),
              onTap: () {
                // --- SIMPLE NAMED ROUTE ---
                Navigator.pop(context); // Close drawer
                Navigator.pushNamed(context, aboutUsRoute);
              },
            ),
          ],
        ),
      ),
      // Body for context-specific navigation
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product.name),
            subtitle: const Text('Tap to see details'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // --- IMPERATIVE NAVIGATION (push) ---
              // This is NOT a named route. We build the route directly.
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailScreen(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}