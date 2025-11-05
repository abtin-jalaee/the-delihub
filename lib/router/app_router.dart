import 'package:go_router/go_router.dart';
import 'package:the_delihub/screens/customer/orders_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/vendor/vendor_screen.dart';
import '../screens/vendor/vendor_dashboard.dart';
import '../screens/vendor/add_product_screen.dart';
import '../screens/customer/cart_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/vendor/:id',
        builder: (context, state) {
          final vendorId = state.pathParameters['id']!;
          return VendorScreen(vendorId: vendorId);
        },
      ),
      GoRoute(
        path: '/vendor-dashboard',
        builder: (context, state) => const VendorDashboard(),
      ),
      GoRoute(
        path: '/add-product',
        builder: (context, state) => const AddProductScreen(),
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: '/orders',
        builder: (context, state) => const OrdersScreen(),
      ),
    ],
  );
}