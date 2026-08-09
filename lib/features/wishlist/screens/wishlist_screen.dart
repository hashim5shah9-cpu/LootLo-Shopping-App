import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/animations.dart';
import '../../../core/widgets/app_image.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/price_text.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';
import '../../../core/widgets/responsive/responsive_grid.dart';
import '../../../data/mock/mock_data.dart';
import '../../cart/providers/cart_provider.dart';
import '../../catalog/models/product.dart';
import '../providers/wishlist_provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final items = wishlist.items(MockData.products);

    return GradientScaffold(
      appBar: AppBar(
        title: Text('Wishlist (${items.length})'),
      ),
      body: items.isEmpty
          ? const EmptyState(
              icon: Icons.favorite_border_rounded,
              title: 'No favorites yet',
              message:
                  'Tap the heart on any product to save it here for later.',
              actionLabel: 'Explore Products',
            )
          : ResponsiveContent(
              maxWidth: 1100,
              child: ResponsiveGrid(
                itemCount: items.length,
                aspectRatio: 0.8,
                itemBuilder: (context, index) {
                  final product = items[index];
                  return FadeInWidget(
                    delay: Duration(milliseconds: 60 * index),
                    duration: const Duration(milliseconds: 400),
                    offsetY: 0.2,
                    child: _WishlistCard(product: product),
                  );
                },
              ),
            ),
    );
  }
}

class _WishlistCard extends StatelessWidget {
  const _WishlistCard({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final wishlist = context.watch<WishlistProvider>();
    final cart = context.watch<CartProvider>();

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => context.push('/product/${product.id}'),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(imageUrl: product.images.first),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Material(
                      color: scheme.surface.withValues(alpha: 0.92),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => wishlist.remove(product.id),
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: scheme.outline,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                PriceText(
                  price: product.price,
                  originalPrice: product.originalPrice,
                  size: 14,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 38),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                    ),
                    onPressed: product.isInStock
                        ? () {
                            cart.add(product);
                            wishlist.remove(product.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${product.name} moved to cart'),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        : null,
                    icon: const Icon(Icons.add_shopping_cart_rounded, size: 16),
                    label: const Text('Add to Cart', style: TextStyle(fontSize: 12)),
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
