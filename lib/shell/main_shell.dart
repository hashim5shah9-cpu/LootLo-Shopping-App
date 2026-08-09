import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_theme.dart';
import '../core/theme/theme_controller.dart';
import '../core/widgets/responsive/breakpoints.dart';
import '../features/cart/providers/cart_provider.dart';
import '../features/vouchers/providers/voucher_provider.dart';
import '../features/wishlist/providers/wishlist_provider.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final device = Breakpoints.of(width);
        final index = _index(context);

        if (device == DeviceType.tablet) {
          return Material(
            child: Row(
              children: [
                _TabletRail(selectedIndex: index),
                const VerticalDivider(width: 1),
                Expanded(child: child),
              ],
            ),
          );
        }

        if (device == DeviceType.desktop) {
          return Material(
            child: Column(
              children: [
                _DesktopTopBar(selectedIndex: index),
                Expanded(child: child),
              ],
            ),
          );
        }

        // Mobile
        return Material(
          child: Column(
            children: [
              Expanded(child: child),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _MobileNav(selectedIndex: index),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  int _index(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    if (path.startsWith('/shop')) return 1;
    if (path.startsWith('/deals')) return 2;
    if (path.startsWith('/cart')) return 3;
    if (path.startsWith('/wishlist')) return 4;
    if (path.startsWith('/profile')) return 5;
    return 0;
  }
}

class _MobileNav extends StatelessWidget {
  const _MobileNav({required this.selectedIndex});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final wishlist = context.watch<WishlistProvider>();
    final voucherProvider = context.watch<VoucherProvider>();
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: (index) => context.go(_pathFor(index)),
      destinations: [
        const NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        const NavigationDestination(
          icon: Icon(Icons.category_outlined),
          selectedIcon: Icon(Icons.category_rounded),
          label: 'Shop',
        ),
        NavigationDestination(
          icon: Badge(
            isLabelVisible: voucherProvider.hasAppliedVouchers,
            label: Text('${voucherProvider.appliedCodes.length}'),
            child: const Icon(Icons.local_fire_department_outlined),
          ),
          selectedIcon: Badge(
            isLabelVisible: voucherProvider.hasAppliedVouchers,
            label: Text('${voucherProvider.appliedCodes.length}'),
            child: const Icon(Icons.local_fire_department_rounded),
          ),
          label: 'Deals',
        ),
        NavigationDestination(
          icon: Badge(
            isLabelVisible: cart.itemCount > 0,
            label: Text('${cart.itemCount}'),
            child: const Icon(Icons.shopping_cart_outlined),
          ),
          selectedIcon: Badge(
            isLabelVisible: cart.itemCount > 0,
            label: Text('${cart.itemCount}'),
            child: const Icon(Icons.shopping_cart_rounded),
          ),
          label: 'Cart',
        ),
        NavigationDestination(
          icon: Badge(
            isLabelVisible: wishlist.count > 0,
            label: Text('${wishlist.count}'),
            child: const Icon(Icons.favorite_outline_rounded),
          ),
          selectedIcon: Badge(
            isLabelVisible: wishlist.count > 0,
            label: Text('${wishlist.count}'),
            child: const Icon(Icons.favorite_rounded),
          ),
          label: 'Wishlist',
        ),
        const NavigationDestination(
          icon: Icon(Icons.person_outline_rounded),
          selectedIcon: Icon(Icons.person_rounded),
          label: 'Profile',
        ),
      ],
    );
  }
}

class _TabletRail extends StatelessWidget {
  const _TabletRail({required this.selectedIndex});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final voucherProvider = context.watch<VoucherProvider>();
    return NavigationRail(
      selectedIndex: selectedIndex,
      onDestinationSelected: (index) => context.go(_pathFor(index)),
      labelType: NavigationRailLabelType.all,
      destinations: [
        const NavigationRailDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: Text('Home'),
        ),
        const NavigationRailDestination(
          icon: Icon(Icons.category_outlined),
          selectedIcon: Icon(Icons.category_rounded),
          label: Text('Shop'),
        ),
        NavigationRailDestination(
          icon: Badge(
            isLabelVisible: voucherProvider.hasAppliedVouchers,
            label: Text('${voucherProvider.appliedCodes.length}'),
            child: const Icon(Icons.local_fire_department_outlined),
          ),
          selectedIcon: Badge(
            isLabelVisible: voucherProvider.hasAppliedVouchers,
            label: Text('${voucherProvider.appliedCodes.length}'),
            child: const Icon(Icons.local_fire_department_rounded),
          ),
          label: const Text('Deals'),
        ),
        NavigationRailDestination(
          icon: Badge(
            isLabelVisible: cart.itemCount > 0,
            label: Text('${cart.itemCount}'),
            child: const Icon(Icons.shopping_cart_outlined),
          ),
          selectedIcon: Badge(
            isLabelVisible: cart.itemCount > 0,
            label: Text('${cart.itemCount}'),
            child: const Icon(Icons.shopping_cart_rounded),
          ),
          label: const Text('Cart'),
        ),
        const NavigationRailDestination(
          icon: Icon(Icons.favorite_outline_rounded),
          selectedIcon: Icon(Icons.favorite_rounded),
          label: Text('Wishlist'),
        ),
        const NavigationRailDestination(
          icon: Icon(Icons.person_outline_rounded),
          selectedIcon: Icon(Icons.person_rounded),
          label: Text('Profile'),
        ),
      ],
    );
  }
}

class _DesktopTopBar extends StatelessWidget {
  const _DesktopTopBar({required this.selectedIndex});

  final int selectedIndex;

  static const _tabs = ['Home', 'Shop', 'Deals', 'Cart', 'Wishlist', 'Profile'];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final voucherProvider = context.watch<VoucherProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 64,
      decoration: BoxDecoration(
        gradient: isDark
            ? AppColors.darkBackgroundGradient
            : LinearGradient(
                colors: [Colors.white, const Color(0xFFFAFBFF)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? AppColors.borderDark.withValues(alpha: 0.5)
                : AppColors.borderLight,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.2)
                : Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 24),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 600),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(scale: value, child: child);
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.storefront_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 32),
          ...List.generate(_tabs.length, (i) {
            final isSelected = selectedIndex == i;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: TextButton(
                  onPressed: () => context.go(_pathFor(i)),
                  style: TextButton.styleFrom(
                    foregroundColor: isSelected
                        ? (isDark ? AppColors.primaryLight : AppColors.primary)
                        : (isDark ? AppColors.textMutedDark : AppColors.textMutedLight),
                    backgroundColor: isSelected
                        ? (isDark
                            ? AppColors.primary.withValues(alpha: 0.12)
                            : AppColors.primary.withValues(alpha: 0.08))
                        : null,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    _tabs[i],
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(width: 16),
          if (voucherProvider.hasAppliedVouchers)
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.confirmation_number_rounded, size: 14, color: AppColors.success),
                  const SizedBox(width: 6),
                  Text(
                    '${voucherProvider.appliedCodes.length} Active',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.success),
                  ),
                ],
              ),
            ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? AppColors.cardDark : AppColors.surfaceLight.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              tooltip: 'Cart',
              onPressed: () => context.go('/cart'),
              icon: Badge(
                isLabelVisible: cart.itemCount > 0,
                label: Text('${cart.itemCount}'),
                child: Icon(
                  Icons.shopping_cart_outlined,
                  color: isDark ? AppColors.textDark : null,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? AppColors.cardDark : AppColors.surfaceLight.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              tooltip: 'Dark Mode Toggle',
              onPressed: () => context.read<ThemeController>().toggle(),
              icon: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                color: isDark ? AppColors.accent : AppColors.textMutedDark,
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }
}

String _pathFor(int index) {
  switch (index) {
    case 1:
      return '/shop';
    case 2:
      return '/deals';
    case 3:
      return '/cart';
    case 4:
      return '/wishlist';
    case 5:
      return '/profile';
    default:
      return '/';
  }
}
