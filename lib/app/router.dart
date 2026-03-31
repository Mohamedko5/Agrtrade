import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/models/models.dart';
import '../core/services/providers.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/splash_screen.dart';
import '../features/customers/presentation/admin_customers_screen.dart';
import '../features/customers/presentation/customer_cart_screen.dart';
import '../features/customers/presentation/customer_checkout_screen.dart';
import '../features/customers/presentation/customer_home_screen.dart';
import '../features/customers/presentation/customer_invoices_screen.dart';
import '../features/customers/presentation/customer_orders_screen.dart';
import '../features/customers/presentation/customer_product_detail_screen.dart';
import '../features/customers/presentation/customer_products_screen.dart';
import '../features/dashboard/presentation/admin_dashboard_screen.dart';
import '../features/finance/presentation/finance_screen.dart';
import '../features/inventory/presentation/inventory_screen.dart';
import '../features/invoices/presentation/invoices_screen.dart';
import '../features/orders/presentation/orders_screen.dart';
import '../features/price_prediction/presentation/price_prediction_screen.dart';
import '../features/products/presentation/product_detail_screen.dart';
import '../features/products/presentation/products_screen.dart';
import '../features/profile/presentation/customer_profile_screen.dart';
import '../features/reports/presentation/reports_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/warehouses/presentation/warehouses_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: auth,
    redirect: (context, state) {
      final location = state.uri.path;
      final user = auth.currentUser;
      final isEntry = location == '/' || location == '/login';

      if (user == null) {
        return isEntry ? null : '/login';
      }

      if (isEntry) {
        return user.role == UserRole.customer
            ? '/customer/home'
            : '/admin/dashboard';
      }

      if (user.role == UserRole.customer && location.startsWith('/admin')) {
        return '/customer/home';
      }

      if (user.role != UserRole.customer && location.startsWith('/customer')) {
        return '/admin/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/admin/dashboard',
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(
        path: '/admin/products',
        builder: (context, state) => const ProductsScreen(),
      ),
      GoRoute(
        path: '/admin/products/:id',
        builder: (context, state) =>
            ProductDetailScreen(productId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/admin/warehouses',
        builder: (context, state) => const WarehousesScreen(),
      ),
      GoRoute(
        path: '/admin/inventory',
        builder: (context, state) => const InventoryScreen(),
      ),
      GoRoute(
        path: '/admin/finance',
        builder: (context, state) => const FinanceScreen(),
      ),
      GoRoute(
        path: '/admin/invoices',
        builder: (context, state) => const InvoicesScreen(),
      ),
      GoRoute(
        path: '/admin/orders',
        builder: (context, state) => const OrdersScreen(),
      ),
      GoRoute(
        path: '/admin/predictions',
        builder: (context, state) => const PricePredictionScreen(),
      ),
      GoRoute(
        path: '/admin/reports',
        builder: (context, state) => const ReportsScreen(),
      ),
      GoRoute(
        path: '/admin/customers',
        builder: (context, state) => const AdminCustomersScreen(),
      ),
      GoRoute(
        path: '/admin/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/customer/home',
        builder: (context, state) => const CustomerHomeScreen(),
      ),
      GoRoute(
        path: '/customer/products',
        builder: (context, state) => const CustomerProductsScreen(),
      ),
      GoRoute(
        path: '/customer/products/:id',
        builder: (context, state) =>
            CustomerProductDetailScreen(productId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/customer/cart',
        builder: (context, state) => const CustomerCartScreen(),
      ),
      GoRoute(
        path: '/customer/checkout',
        builder: (context, state) => const CustomerCheckoutScreen(),
      ),
      GoRoute(
        path: '/customer/orders',
        builder: (context, state) => const CustomerOrdersScreen(),
      ),
      GoRoute(
        path: '/customer/invoices',
        builder: (context, state) => const CustomerInvoicesScreen(),
      ),
      GoRoute(
        path: '/customer/profile',
        builder: (context, state) => const CustomerProfileScreen(),
      ),
    ],
  );
});
