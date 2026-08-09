import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_image.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/price_text.dart';
import '../../../core/widgets/rating_stars.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';
import '../../../data/mock/mock_data.dart';
import '../../auth/providers/auth_provider.dart';
import '../../cart/providers/cart_provider.dart';
import '../../wishlist/providers/wishlist_provider.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final String productId;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late final Product _product = MockData.products.firstWhere(
    (p) => p.id == widget.productId,
    orElse: () => MockData.products.first,
  );

  int _page = 0;
  int _quantity = 1;
  final Map<String, String> _selectedVariant = {};

  bool get _canAddToCart => _product.isInStock;

  String get _variantLabel {
    if (_selectedVariant.isEmpty) return '';
    return _selectedVariant.entries
        .map((e) => '${e.key}: ${e.value}')
        .join(', ');
  }

  void _showLoginDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Login Required'),
        content: const Text(
          'Please login or register to add products to cart and make purchases.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              context.push('/login');
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final isWished = wishlist.contains(_product.id);

    return GradientScaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: isWished ? 'Remove from wishlist' : 'Add to wishlist',
            onPressed: () => wishlist.toggle(_product),
            icon: Icon(
              isWished ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: isWished ? AppColors.secondary : null,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ResponsiveContent(
        maxWidth: 1100,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 800;
            final gallery = _Gallery(
              product: _product,
              page: _page,
              onPageChanged: (page) => setState(() => _page = page),
            );
            final info = _ProductInfo(
              product: _product,
              quantity: _quantity,
              variantLabel: _variantLabel,
              canAddToCart: _canAddToCart,
              selectedVariants: _selectedVariant,
              onVariantSelected: (name, option) =>
                  setState(() => _selectedVariant[name] = option),
              onQuantityChanged: (quantity) =>
                  setState(() => _quantity = quantity),
            );

            return wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: constraints.maxWidth * 0.46, child: gallery),
                      const SizedBox(width: 32),
                      Expanded(child: SingleChildScrollView(child: info)),
                    ],
                  )
                : SingleChildScrollView(
                    child: Column(
                      children: [gallery, info],
                    ),
                  );
          },
        ),
      ),
      bottomNavigationBar: _BottomBar(
        product: _product,
        canAddToCart: _canAddToCart,
        variantLabel: _variantLabel,
        onAddToCart: () {
          final auth = context.read<AuthProvider>();
          if (!auth.isAuthenticated) {
            _showLoginDialog(context);
            return;
          }
          final cart = context.read<CartProvider>();
          cart.add(
            _product,
            quantity: _quantity,
            variant: _variantLabel,
          );
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${_product.name} added to cart'),
              duration: const Duration(seconds: 5),
              showCloseIcon: true,
              action: SnackBarAction(
                label: 'View Cart',
                onPressed: () {
                  GoRouter.of(context).go('/cart');
                },
              ),
            ),
          );
        },
        onBuyNow: () {
          final auth = context.read<AuthProvider>();
          if (!auth.isAuthenticated) {
            _showLoginDialog(context);
            return;
          }
          final cart = context.read<CartProvider>();
          cart.add(
            _product,
            quantity: _quantity,
            variant: _variantLabel,
          );
          GoRouter.of(context).go('/checkout');
        },
      ),
    );
  }
}

class _Gallery extends StatelessWidget {
  const _Gallery({
    required this.product,
    required this.page,
    required this.onPageChanged,
  });

  final Product product;
  final int page;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1.1,
          child: PageView.builder(
            itemCount: product.images.length,
            onPageChanged: onPageChanged,
            itemBuilder: (context, index) => AppImage(
              imageUrl: product.images[index],
              borderRadius: 20,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(product.images.length, (i) {
            final selected = i == page;
            return GestureDetector(
              onTap: () => onPageChanged(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selected
                        ? scheme.primary
                        : scheme.outlineVariant,
                    width: selected ? 2 : 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(9),
                  child: AppImage(
                    imageUrl: product.images[i],
                    borderRadius: 0,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _ProductInfo extends StatelessWidget {
  const _ProductInfo({
    required this.product,
    required this.quantity,
    required this.variantLabel,
    required this.canAddToCart,
    required this.selectedVariants,
    required this.onVariantSelected,
    required this.onQuantityChanged,
  });

  final Product product;
  final int quantity;
  final String variantLabel;
  final bool canAddToCart;
  final Map<String, String> selectedVariants;
  final void Function(String name, String option) onVariantSelected;
  final ValueChanged<int> onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                product.brand.toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  letterSpacing: 1,
                  fontWeight: FontWeight.w600,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: (product.isInStock ? AppColors.success : AppColors.error)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  product.isInStock ? 'In Stock' : 'Out of Stock',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color:
                        product.isInStock ? AppColors.success : AppColors.error,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            product.name,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 10),
          RatingStars(
            rating: product.rating,
            size: 18,
            count: product.reviewCount,
          ),
          const SizedBox(height: 14),
          PriceText(
            price: product.price,
            originalPrice: product.originalPrice,
            size: 24,
          ),
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 18),
          for (final variant in product.variants) ...[
            Text(variant.name, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: variant.options.map((option) {
                final selected = selectedVariants[variant.name] == option;
                return ChoiceChip(
                  label: Text(option),
                  selected: selected,
                  onSelected: (_) => onVariantSelected(variant.name, option),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
          ],
          Row(
            children: [
              Text('Quantity', style: Theme.of(context).textTheme.titleMedium),
              const Spacer(),
              _QuantityStepper(
                value: quantity,
                onChanged: canAddToCart ? onQuantityChanged : null,
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 18),
          Text('Description', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            product.description,
            style: TextStyle(height: 1.6, color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          Text('Ratings & Reviews', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          if (product.reviews.isEmpty)
            Text(
              'No reviews yet. Be the first to review!',
              style: TextStyle(color: scheme.outline),
            )
          else
            ...product.reviews.map((review) => _ReviewTile(review: review)),
        ],
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: onChanged == null ? null : () => onChanged!(value - 1),
            icon: const Icon(Icons.remove_rounded, size: 18),
          ),
          Text('$value', style: const TextStyle(fontWeight: FontWeight.w700)),
          IconButton(
            onPressed: onChanged == null ? null : () => onChanged!(value + 1),
            icon: const Icon(Icons.add_rounded, size: 18),
          ),
        ],
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: scheme.primary.withValues(alpha: 0.15),
                child: Text(
                  review.userName.characters.first,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  review.userName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                '${review.date.day}/${review.date.month}/${review.date.year}',
                style: TextStyle(fontSize: 12, color: scheme.outline),
              ),
            ],
          ),
          const SizedBox(height: 8),
          RatingStars(rating: review.rating, size: 14, showCount: false),
          const SizedBox(height: 6),
          Text(review.comment, style: TextStyle(height: 1.5)),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.product,
    required this.canAddToCart,
    required this.variantLabel,
    required this.onAddToCart,
    required this.onBuyNow,
  });

  final Product product;
  final bool canAddToCart;
  final String variantLabel;
  final VoidCallback onAddToCart;
  final VoidCallback onBuyNow;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final inCart = cart.itemFor(product, variantLabel) != null;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.4),
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: canAddToCart ? onAddToCart : null,
                child: inCart
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle_rounded, size: 18),
                          SizedBox(width: 6),
                          Text('In Cart'),
                        ],
                      )
                    : const Text('Add to Cart'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: canAddToCart ? onBuyNow : null,
                child: const Text('Buy Now'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
