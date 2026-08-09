import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:loot_lo/app/app.dart';
import 'package:loot_lo/core/theme/theme_controller.dart';
import 'package:loot_lo/data/mock/mock_data.dart';
import 'package:loot_lo/features/auth/providers/auth_provider.dart';
import 'package:loot_lo/features/cart/providers/cart_provider.dart';
import 'package:loot_lo/features/catalog/providers/catalog_provider.dart';
import 'package:loot_lo/features/checkout/providers/order_provider.dart';
import 'package:loot_lo/features/wishlist/providers/wishlist_provider.dart';

void main() {
  testWidgets('App boots and shows home screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeController(false)),
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(
            create: (_) => CatalogProvider(allProducts: MockData.products),
          ),
          ChangeNotifierProvider(create: (_) => CartProvider()),
          ChangeNotifierProvider(create: (_) => WishlistProvider()),
          ChangeNotifierProvider(create: (_) => OrderProvider()),
        ],
        child: const App(),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Modern Commerce'), findsWidgets);
    expect(find.text('Categories'), findsOneWidget);
  });

  test('Cart math is correct', () {
    final cart = CartProvider();
    cart.add(MockData.products.first, quantity: 2);
    expect(cart.itemCount, 2);
    expect(cart.subtotal, closeTo(MockData.products.first.price * 2, 0.001));
    cart.updateQuantity(MockData.products.first.id, '', 1);
    expect(cart.itemCount, 1);
    cart.remove(MockData.products.first.id, '');
    expect(cart.isEmpty, true);
  });
}
