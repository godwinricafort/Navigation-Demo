import 'package:flutter/material.dart';
import 'routes.dart'; // Import your new router

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Navigation Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Tell MaterialApp to use the onGenerateRoute function from your router.
      // This is the "Method 2" from your notes.
      onGenerateRoute: AppRouter.generateRoute,

      // Set the initial route that the app will open to.
      initialRoute: productListRoute,
    );
  }
}