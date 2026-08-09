import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/animations.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';
import '../../auth/providers/auth_provider.dart';
import '../../checkout/providers/order_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final orderProvider = context.watch<OrderProvider>();
    final orders = orderProvider.orders;

    if (!auth.isAuthenticated || auth.user == null) {
      return GradientScaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: ResponsiveContent(
          maxWidth: 900,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_outline_rounded,
                    size: 64, color: Theme.of(context).colorScheme.outline),
                const SizedBox(height: 16),
                Text(
                  'Sign in to view your profile',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () => context.go('/login'),
                  icon: const Icon(Icons.login_rounded),
                  label: const Text('Login'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final user = auth.user!;

    return GradientScaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ResponsiveContent(
        maxWidth: 900,
        child: Builder(
          builder: (context) {
            final controller = ScrollController();
            return Scrollbar(
              controller: controller,
              thumbVisibility: true,
              child: ListView(
                controller: controller,
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                children: [
                  FadeInWidget(
                    duration: const Duration(milliseconds: 400),
                    child: _ProfileHeader(
                      name: user.name,
                      email: user.email,
                      phone: user.phone,
                      avatarUrl: user.avatarUrl,
                    ),
                  ),
                  const SizedBox(height: 24),
                  FadeInWidget(
                    delay: const Duration(milliseconds: 100),
                    duration: const Duration(milliseconds: 400),
                    child: _MenuGroup(
                      items: [
                        _MenuItem(
                          icon: Icons.receipt_long_outlined,
                          title: 'My Orders',
                          subtitle: '${orders.length} order${orders.length == 1 ? '' : 's'}',
                          onTap: () => context.push('/orders'),
                        ),
                        _MenuItem(
                          icon: Icons.location_on_outlined,
                          title: 'My Addresses',
                          subtitle: '${orderProvider.addresses.length} saved',
                          onTap: () => context.push('/addresses'),
                        ),
                        _MenuItem(
                          icon: Icons.favorite_outline_rounded,
                          title: 'Wishlist',
                          onTap: () => context.go('/wishlist'),
                        ),
                        _MenuItem(
                          icon: Icons.confirmation_number_rounded,
                          title: 'Vouchers',
                          onTap: () => context.go('/vouchers'),
                        ),
                        _MenuItem(
                          icon: Icons.local_fire_department_rounded,
                          title: 'Deals',
                          onTap: () => context.go('/deals'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  FadeInWidget(
                    delay: const Duration(milliseconds: 150),
                    duration: const Duration(milliseconds: 400),
                    child: _MenuGroup(
                      items: [
                        _MenuItem(
                          icon: Icons.info_outline_rounded,
                          title: 'About Us',
                          onTap: () => context.go('/about'),
                        ),
                        _MenuItem(
                          icon: Icons.mail_outline_rounded,
                          title: 'Contact Us',
                          onTap: () => context.go('/contact'),
                        ),
                        _MenuItem(
                          icon: Icons.privacy_tip_outlined,
                          title: 'Privacy Policy',
                          onTap: () => context.go('/privacy'),
                        ),
                        _MenuItem(
                          icon: Icons.description_outlined,
                          title: 'Terms & Conditions',
                          onTap: () => context.go('/terms'),
                        ),
                        _MenuItem(
                          icon: Icons.help_outline_rounded,
                          title: 'FAQ',
                          onTap: () => context.go('/faq'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  FadeInWidget(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 400),
                    child: _MenuGroup(
                      items: [
                        _MenuItem(
                          icon: Icons.dark_mode_outlined,
                          title: 'Dark Mode',
                          trailing: _DarkModeSwitch(),
                          onTap: () {},
                        ),
                        _MenuItem(
                          icon: Icons.help_outline_rounded,
                          title: 'Help & Support',
                          onTap: () {},
                        ),
                        _MenuItem(
                          icon: Icons.info_outline_rounded,
                          title: 'About',
                          subtitle: 'Version 1.0.0',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  FadeInWidget(
                    delay: const Duration(milliseconds: 300),
                    duration: const Duration(milliseconds: 400),
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        await auth.logout();
                        if (context.mounted) {
                          context.read<OrderProvider>().init(null);
                          context.go('/');
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side: const BorderSide(color: AppColors.error),
                      ),
                      icon: const Icon(Icons.logout_rounded),
                      label: const Text('Log Out'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
  });

  final String name;
  final String email;
  final String? phone;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: Icon(
              Icons.person_rounded,
              size: 32,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
                if (phone != null && phone!.isNotEmpty)
                  Text(
                    phone!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuGroup extends StatelessWidget {
  const _MenuGroup({required this.items});

  final List<_MenuItem> items;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Column(
        children: items
            .map((item) => _MenuTile(item: item, isDark: isDark))
            .toList(),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.item, required this.isDark});

  final _MenuItem item;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                item.icon,
                size: 18,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.textDark : AppColors.textLight,
                    ),
                  ),
                  if (item.subtitle != null)
                    Text(
                      item.subtitle!,
                      style: TextStyle(
                        fontSize: 12,
                        color:
                            isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                      ),
                    ),
                ],
              ),
            ),
            if (item.trailing != null) item.trailing!,
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem {
  const _MenuItem({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback onTap;
}

class _DarkModeSwitch extends StatelessWidget {
  const _DarkModeSwitch();

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeController>(
      builder: (context, controller, _) {
        return Switch(
          value: controller.isDark,
          onChanged: (_) => controller.toggle(),
        );
      },
    );
  }
}
