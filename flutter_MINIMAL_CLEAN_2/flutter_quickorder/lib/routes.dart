import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/restaurant_detail_screen.dart';
import 'screens/product_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/rating_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/tasks_screen.dart';
import 'screens/firestore_register_screen.dart';
import 'screens/supabase_products_screen.dart';
import 'models/sample_models.dart';

class Routes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String restaurant = '/restaurant';
  static const String product = '/product';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String rating = '/rating';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String tasks = '/tasks';
  static const String fsRegister = '/fs_register';
  static const String supaProducts = '/supa_products';

  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case Routes.signup:
        return MaterialPageRoute(builder: (_) => SignupScreen());
      case Routes.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case Routes.restaurant:
        final restaurant = settings.arguments as Restaurant? ?? sampleRestaurants[0];
        return MaterialPageRoute(builder: (_) => RestaurantDetailScreen(restaurant: restaurant));
      case Routes.product:
        final product = settings.arguments as Product? ?? sampleProducts[0];
        return MaterialPageRoute(builder: (_) => ProductScreen(product: product));
      case Routes.cart:
        return MaterialPageRoute(builder: (_) => CartScreen());
      case Routes.checkout:
        return MaterialPageRoute(builder: (_) => CheckoutScreen());
      case Routes.rating:
        return MaterialPageRoute(builder: (_) => RatingScreen());
      case Routes.profile:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      case Routes.settings:
        return MaterialPageRoute(builder: (_) => SettingsScreen());
      case Routes.tasks:
        return MaterialPageRoute(builder: (_) => TasksScreen());
      case Routes.fsRegister:
        return MaterialPageRoute(builder: (_) => FirestoreRegisterScreen());
      case Routes.supaProducts:
        return MaterialPageRoute(builder: (_) => SupabaseProductsScreen());
      default:
        return null;
    }
  }
}
