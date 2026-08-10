import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/app.dart';
import 'core/database/app_database.dart';
import 'core/storage/session_store.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'data/mock/mock_data.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/cart/providers/cart_provider.dart';
import 'features/catalog/providers/catalog_provider.dart';
import 'features/checkout/providers/order_provider.dart';
import 'features/rewards/providers/rewards_provider.dart';
import 'features/splash/splash_screen.dart';
import 'features/vouchers/providers/voucher_provider.dart';
import 'features/wishlist/providers/wishlist_provider.dart';

class _LootLoApp extends StatefulWidget {
  const _LootLoApp({required this.child});

  final Widget child;

  @override
  State<_LootLoApp> createState() => _LootLoAppState();
}

class _LootLoAppState extends State<_LootLoApp> {
  bool _showSplash = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2600), () {
      if (mounted) setState(() => _showSplash = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return _showSplash
        ? Directionality(
            textDirection: TextDirection.ltr,
            child: Theme(
              data: ThemeData(useMaterial3: true, colorSchemeSeed: AppColors.primary),
              child: Material(
                child: SizedBox.expand(
                  child: SplashScreen(onComplete: () {}),
                ),
              ),
            ),
          )
        : widget.child;
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppDatabase.init();
  await SessionStore.init();

  final savedDarkMode = AppDatabase.getDarkMode();
  final savedUserId = AppDatabase.getCurrentUserId();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeController(savedDarkMode),
        ),
        ChangeNotifierProvider(
          create: (_) => AuthProvider()..initFromDatabase(savedUserId),
        ),
        ChangeNotifierProvider(
          create: (_) => CatalogProvider(allProducts: MockData.products),
        ),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(
          create: (_) => OrderProvider()..init(savedUserId),
        ),
        ChangeNotifierProvider(create: (_) => VoucherProvider()),
        ChangeNotifierProvider(create: (_) => RewardsProvider()..init()),
      ],
      child: const _LootLoApp(child: App()),
    ),
  );
}
