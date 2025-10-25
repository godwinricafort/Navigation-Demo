import 'package:flutter/material.dart';
import 'models/user.dart';

// Import all your screens
import 'screens/product_list_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/about_us_screen.dart';
// Note: product_detail_screen.dart is NOT imported here
// because we will navigate to it imperatively (with Navigator.push)

// --- Define Route Names as Constants ---
// This prevents typos when calling pushNamed
const String productListRoute = '/';
const String profileRoute = '/profile';
const String settingsRoute = '/settings';
const String aboutUsRoute = '/about';

class AppRouter {
  /// This is the onGenerateRoute callback from your notes.
  /// It's called every time Navigator.pushNamed is used.
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // settings.name contains the string (e.g., '/profile')
    // settings.arguments contains the data (e.g., a User object)

    switch (settings.name) {
      case productListRoute:
        return MaterialPageRoute(builder: (_) => ProductListScreen());

      case settingsRoute:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
        
      case aboutUsRoute:
        return MaterialPageRoute(builder: (_) => AboutUsScreen());

      case profileRoute:
        // This demonstrates type-safe argument passing (Method 2)
        if (settings.arguments is User) {
          final user = settings.arguments as User;
          return MaterialPageRoute(
            builder: (_) => ProfileScreen(user: user),
          );
        }
        // If args are not the correct type, show an error
        return _errorRoute();

      default:
        // If the route name is not found
        return _errorRoute();
    }
  }

  // A private helper function for showing an error screen
  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Page not found')),
      );
    });
  }
}