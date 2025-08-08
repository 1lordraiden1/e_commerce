import 'package:flutter/material.dart';
import 'package:e_commerce/features/auth/presentation/screens/splash_screen.dart';
import 'package:e_commerce/features/auth/presentation/screens/login_screen.dart';
import 'package:e_commerce/features/auth/presentation/screens/register_screen.dart';
import 'package:e_commerce/features/home/presentation/screens/home_screen.dart';

/// Class that defines all the routes in the application.
class AppRoutes {
  // Core routes
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  
  // Auth routes
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String verifyEmail = '/verify-email';
  
  // Main app routes
  static const String home = '/home';
  static const String main = '/main';
  static const String productList = '/product-list';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String wishlist = '/wishlist';
  static const String checkout = '/checkout';
  static const String payment = '/payment';
  static const String orderConfirmation = '/order-confirmation';
  static const String orderHistory = '/order-history';
  static const String orderDetail = '/order-detail';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String addresses = '/addresses';
  static const String addAddress = '/add-address';
  static const String editAddress = '/edit-address';
  static const String notifications = '/notifications';
  static const String search = '/search';
  static const String filter = '/filter';
  static const String categories = '/categories';
  static const String reviews = '/reviews';
  static const String addReview = '/add-review';
  
  // New routes for enhanced functionality
  static const String productReviews = '/product-reviews';
  static const String paymentMethods = '/payment-methods';
  static const String addPaymentMethod = '/add-payment-method';
  static const String shippingAddress = '/shipping-address';
  static const String addShippingAddress = '/add-shipping-address';
  static const String orders = '/orders';
  static const String orderTracking = '/order-tracking';
  static const String changePassword = '/change-password';
  static const String paymentCards = '/payment-cards';
  static const String addPaymentCard = '/add-payment-card';
  static const String help = '/help';
  static const String about = '/about';
}

/// Route generator for the application.
/// 
/// This class is responsible for generating routes based on the route name.
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Extract arguments if any
    final args = settings.arguments;
    
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
        
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
        
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
        
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      
      // Default route for undefined routes
      default:
        return _errorRoute();
    }
  }
  
  // Error route for undefined routes
  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
        ),
        body: const Center(
          child: Text('Route not found'),
        ),
      );
    });
  }
  
  /// Creates a custom page route with a slide transition.
  static PageRouteBuilder createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);
        
        return SlideTransition(position: offsetAnimation, child: child);
      },
    );
  }
  
  /// Creates a custom page route with a fade transition.
  static PageRouteBuilder createFadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}