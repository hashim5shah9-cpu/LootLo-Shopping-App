import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/price_text.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../data/mock/mock_data.dart';
import '../../cart/providers/cart_provider.dart';
import '../../catalog/models/product.dart';

class B2G1Screen extends StatefulWidget {
  const B2G1Screen({super.key});

  @override
  State<B2G1Screen> createState() => _B2G1ScreenState();
}

class _B2G1ScreenState extends State<B2G1Screen> {
  final Set<String> _selectedProductIds = {};

  List<Product> get _eligibleProducts => MockData.b2g1Products;

  bool get _canClaimFree => _selectedProductIds.length >= 2;

  Product? get _cheapestSelected {
    if (_selectedProductIds.isEmpty) return null;
    final selected = _eligibleProducts
        .where((p) => _selectedProductIds.contains(p.id))
        .toList();
    if (selected.isEmpty) return null;
    selected.sort((a, b) => a.price.compareTo(b.price));
    return selected.first;
  }

  void _toggleSelection(String productId) {
    setState(() {
      if (_selectedProductIds.contains(productId)) {
        _selectedProductIds.remove(productId);
      } else {
        _selectedProductIds.add(productId);
      }
    });
  }

  void _claimFreeProduct() {
    if (!_canClaimFree) return;
    final freeProduct = _cheapestSelected;
    if (freeProduct == null) return;

    final cart = context.read<CartProvider>();
    cart.add(freeProduct, quantity: 1, variant: 'B2G1 FREE');

    setState(() {
      _selectedProductIds.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🎁 ${freeProduct.name} added for FREE!'),
        backgroundColor: AppColors.success,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final products = _eligibleProducts;

    return GradientScaffold(
      appBar: AppBar(
        title: const Text('Buy 2 Get 1 Free'),
        actions: [
          if (_canClaimFree)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: FilledButton.icon(
                onPressed: _claimFreeProduct,
                icon: const Icon(Icons.card_giftcard_rounded, size: 18),
                label: const Text('Claim Free'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.success,
                ),
              ),
            ),
        ],
      ),
      body: products.isEmpty
          ? const EmptyState(
              icon: Icons.card_giftcard_outlined,
              title: 'No B2G1 offers available',
              message: 'Check back later for exciting deals.',
            )
          : Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withValues(alpha: 0.1),
                        AppColors.secondary.withValues(alpha: 0.05),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline_rounded,
                          color: AppColors.primary, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Select any 2 products to get the cheapest one FREE!',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.textDark
                                : AppColors.textLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      final isSelected =
                          _selectedProductIds.contains(product.id);
                      final isCheapest =
                          _cheapestSelected?.id == product.id &&
                              _canClaimFree;

                      return GestureDetector(
                        onTap: () => _toggleSelection(product.id),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.cardDark
                                : AppColors.surfaceLight,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : isDark
                                      ? AppColors.borderDark
                                      : AppColors.borderLight,
                              width: isSelected ? 2.5 : 1,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: AppColors.primary.withValues(alpha: 0.2),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ]
                                : null,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(16),
                                        ),
                                        child: Image.network(
                                          product.images.first,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          cacheWidth: 400,
                                          cacheHeight: 400,
                                        ),
                                      ),
                                    ),
                                    if (isSelected)
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: Container(
                                          width: 28,
                                          height: 28,
                                          decoration: BoxDecoration(
                                            color: AppColors.primary,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                                color: Colors.white, width: 2),
                                          ),
                                          child: Icon(Icons.check_rounded,
                                              color: Colors.white, size: 18),
                                        ),
                                      ),
                                    if (isCheapest)
                                      Positioned(
                                        top: 8,
                                        left: 8,
                                        child: Container(
                                          padding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.success,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            'FREE',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        PriceText(
                                          price: product.price,
                                          originalPrice: product.originalPrice,
                                          size: 13,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
