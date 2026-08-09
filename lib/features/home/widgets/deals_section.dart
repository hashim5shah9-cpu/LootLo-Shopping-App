import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animations.dart';
import '../../../data/mock/mock_data.dart';
import '../../home/models/deal.dart';
import '../widgets/product_card.dart';

class DealsSection extends StatelessWidget {
  const DealsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeDeals = MockData.activeDeals;
    final pastDeals = MockData.pastDeals;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [
                  AppColors.cardDark.withValues(alpha: 0.6),
                  AppColors.cardDarkElevated.withValues(alpha: 0.4),
                ]
              : [
                  Colors.white,
                  const Color(0xFFFAFBFF),
                  Colors.white.withValues(alpha: 0.7),
                ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? AppColors.borderDark.withValues(alpha: 0.5)
              : AppColors.borderLight.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeInWidget(
                  duration: const Duration(milliseconds: 400),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.local_fire_department_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "Today's Deals",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: isDark ? AppColors.textDark : AppColors.textLight,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () => context.push('/deals'),
                        icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                        label: const Text('View All'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _DealsTabs(
                  activeCount: activeDeals.length,
                  pastCount: pastDeals.length,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _DealsCarousel(activeDeals: activeDeals, pastDeals: pastDeals),
        ],
      ),
    );
  }
}

class _DealsTabs extends StatelessWidget {
  const _DealsTabs({required this.activeCount, required this.pastCount});

  final int activeCount;
  final int pastCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _TabButton(label: 'Active', count: activeCount, isActive: true),
        const SizedBox(width: 12),
        _TabButton(label: 'Past', count: pastCount, isActive: false),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.count,
    required this.isActive,
  });

  final String label;
  final int count;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primary.withValues(alpha: 0.12)
            : (isDark ? AppColors.cardDark : Colors.white),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive
              ? AppColors.primary.withValues(alpha: 0.3)
              : (isDark ? AppColors.borderDark : AppColors.borderLight),
        ),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive
                  ? AppColors.primary
                  : (isDark ? AppColors.textMutedDark : AppColors.textMutedLight),
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.primary.withValues(alpha: 0.15)
                  : (isDark ? AppColors.cardDarkElevated : AppColors.surfaceLight),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isActive
                    ? AppColors.primary
                    : (isDark ? AppColors.textMutedDark : AppColors.textMutedLight),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DealsCarousel extends StatelessWidget {
  const _DealsCarousel({
    required this.activeDeals,
    required this.pastDeals,
  });

  final List<Deal> activeDeals;
  final List<Deal> pastDeals;

  @override
  Widget build(BuildContext context) {
    final displayedDeals = activeDeals.isNotEmpty ? activeDeals : pastDeals;
    final products = displayedDeals.map((deal) {
      return MockData.products.firstWhere(
        (p) => p.id == deal.productId,
        orElse: () => MockData.products.first,
      );
    }).toList();

    if (products.isEmpty) {
      return SizedBox(
        height: 180,
        child: Center(
          child: Text(
            'No deals available right now',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: 260,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        separatorBuilder: (context, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final product = products[index];
          final deal = displayedDeals[index];
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: Duration(milliseconds: 400 + (index * 80)),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return Transform.translate(
                offset: Offset(0, 20 * (1 - value)),
                child: Opacity(
                  opacity: value,
                  child: SizedBox(
                    width: 175,
                    child: Stack(
                      children: [
                        ProductCard(
                          product: product,
                          onTap: () => context.push('/product/${product.id}'),
                        ),
                        if (!deal.isActive)
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'Expired',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
