import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/gradient_scaffold.dart';
import '../features/auth/screens/forgot_password_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/catalog/screens/product_detail_screen.dart';
import '../features/catalog/screens/product_list_screen.dart';
import '../features/checkout/screens/address_form_screen.dart';
import '../features/checkout/screens/checkout_screen.dart';
import '../features/checkout/screens/order_confirmation_screen.dart';
import '../features/checkout/screens/order_detail_screen.dart';
import '../features/checkout/screens/order_history_screen.dart';
import '../features/checkout/models/address.dart';
import '../features/home/screens/deals_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/info/screens/about_us_screen.dart';
import '../features/info/screens/contact_us_screen.dart';
import '../features/info/screens/faq_screen.dart';
import '../features/info/screens/privacy_policy_screen.dart';
import '../features/info/screens/terms_conditions_screen.dart';
import '../features/cart/screens/cart_screen.dart';
import '../features/profile/screens/address_list_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/rewards/screens/rewards_screen.dart';
import '../features/vouchers/screens/voucher_list_screen.dart';
import '../features/wishlist/screens/wishlist_screen.dart';
import '../shell/main_shell.dart';

final _rootKey = GlobalKey<NavigatorState>();
final _shellKey = GlobalKey<NavigatorState>();

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/',
    routes: [
      ShellRoute(
        navigatorKey: _shellKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/shop',
            builder: (context, state) => ProductListScreen(
              args: state.extra as ProductListArgs?,
              initialQuery: (state.uri.queryParameters['q'] ?? ''),
            ),
          ),
          GoRoute(
            path: '/cart',
            builder: (context, state) => const CartScreen(),
          ),
          GoRoute(
            path: '/wishlist',
            builder: (context, state) => const WishlistScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
          GoRoute(
            path: '/orders',
            builder: (context, state) => const OrderHistoryScreen(),
          ),
          GoRoute(
            path: '/deals',
            builder: (context, state) => const DealsScreen(),
          ),
          GoRoute(
            path: '/vouchers',
            builder: (context, state) => const VoucherListScreen(),
          ),
          GoRoute(
            path: '/rewards',
            builder: (context, state) => const RewardsScreen(),
          ),
          GoRoute(
            path: '/azadi-sale',
            builder: (context, state) => const ProductListScreen(
              title: 'Azadi Sale',
              args: ProductListArgs(azadiSaleOnly: true, title: 'Azadi Sale'),
            ),
          ),
          GoRoute(
            path: '/category/:name',
            builder: (context, state) {
              final name = state.pathParameters['name']!;
              return ProductListScreen(
                title: name,
                category: name,
                args: ProductListArgs(category: name, title: name),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/product/:id',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => ProductDetailScreen(
          productId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/order/:id',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => OrderDetailScreen(
          orderId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/checkout',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: '/order-confirmation',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const OrderConfirmationScreen(),
      ),
      GoRoute(
        path: '/address-form',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => AddressFormScreen(
          address: state.extra as Address?,
        ),
      ),
      GoRoute(
        path: '/addresses',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const AddressListScreen(),
      ),
      GoRoute(
        path: '/login',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/about',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const AboutUsScreen(),
      ),
      GoRoute(
        path: '/contact',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const ContactUsScreen(),
      ),
      GoRoute(
        path: '/privacy',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        path: '/terms',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const TermsConditionsScreen(),
      ),
      GoRoute(
        path: '/faq',
        parentNavigatorKey: _rootKey,
        builder: (context, state) => const FaqScreen(),
      ),
    ],
    errorBuilder: (context, state) => GradientScaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline_rounded, size: 64),
            const SizedBox(height: 12),
            Text('Page not found: ${state.uri}'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go('/'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
