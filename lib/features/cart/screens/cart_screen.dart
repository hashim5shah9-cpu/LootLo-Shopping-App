import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animations.dart';
import '../../../core/widgets/app_image.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/price_text.dart';
import '../../../core/config/app_config.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return GradientScaffold(
      appBar: AppBar(
        title: Text('Cart (${cart.itemCount})'),
      ),
      body: cart.isEmpty
          ? const EmptyState(
              icon: Icons.shopping_cart_outlined,
              title: 'Your cart is empty',
              message:
                  'Browse our catalog and add some products to get started.',
              actionLabel: 'Start Shopping',
            )
          : Column(
              children: [
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final controller = ScrollController();
                      return Scrollbar(
                        controller: controller,
                        thumbVisibility: true,
                        child: ListView.separated(
                          controller: controller,
                          padding: const EdgeInsets.only(
                            top: 8,
                            bottom: 24,
                          ),
                          itemCount: cart.items.length + 2,
                          separatorBuilder: (_, _) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return _PromoCodeCard();
                            }
                            if (index == 1 && cart.hasFreeDelivery) {
                              return _FreeDeliveryBanner();
                            }
                            final itemIndex = cart.hasFreeDelivery ? index - 2 : index - 1;
                            if (itemIndex < 0 || itemIndex >= cart.items.length) {
                              return const SizedBox.shrink();
                            }
                            final item = cart.items[itemIndex];
                            return FadeInWidget(
                              delay: Duration(milliseconds: 60 * itemIndex),
                              duration: const Duration(milliseconds: 350),
                              offsetY: 0.15,
                              child: _CartItemTile(item: item),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                _CartSummary(
                  onCheckout: () => context.push('/checkout'),
                ),
              ],
            ),
    );
  }
}

class _PromoCodeCard extends StatefulWidget {
  @override
  State<_PromoCodeCard> createState() => _PromoCodeCardState();
}

class _FreeDeliveryBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.success.withValues(alpha: 0.15),
            AppColors.success.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_shipping_rounded, color: AppColors.success, size: 20),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'FREE DELIVERY on selected items!',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.success,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoCodeCardState extends State<_PromoCodeCard> {
  final _controller = TextEditingController();
  bool _applied = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Icon(Icons.local_offer_outlined, color: scheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _controller,
              enabled: !_applied,
              decoration: const InputDecoration(
                hintText: 'Enter promo code',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
              ),
            ),
          ),
          if (_applied)
            Chip(
              label: Text(_controller.text.toUpperCase()),
              avatar: const Icon(Icons.check_circle_rounded,
                  color: AppColors.success, size: 18),
              onDeleted: () {
                setState(() {
                  _applied = false;
                  _controller.clear();
                });
              },
            )
          else
            TextButton(
              onPressed: () {
                if (_controller.text.trim().isNotEmpty) {
                  setState(() => _applied = true);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Promo code applied (mock)')),
                  );
                }
              },
              child: const Text('Apply'),
            ),
        ],
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  const _CartItemTile({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final product = item.product;
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: item.isFreeGift
            ? AppColors.success.withValues(alpha: 0.05)
            : scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: item.isFreeGift
              ? AppColors.success.withValues(alpha: 0.3)
              : scheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AppImage(
                imageUrl: product.images.first,
                width: 84,
                height: 84,
              ),
              if (item.isFreeGift)
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        bottomRight: Radius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'FREE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    if (!item.isFreeGift)
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        tooltip: 'Remove',
                        onPressed: () => cart.remove(product.id, item.selectedVariant),
                        icon: Icon(
                          Icons.delete_outline_rounded,
                          size: 20,
                          color: scheme.outline,
                        ),
                      ),
                  ],
                ),
                if (item.selectedVariant.isNotEmpty)
                  Text(
                    item.isFreeGift ? 'B2G1 FREE' : item.selectedVariant,
                    style: TextStyle(
                      fontSize: 12,
                      color: item.isFreeGift ? AppColors.success : scheme.outline,
                      fontWeight: item.isFreeGift ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: item.isFreeGift
                          ? Text(
                              'FREE',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.success,
                              ),
                            )
                          : PriceText(price: item.product.price, size: 15),
                    ),
                    if (!item.isFreeGift)
                      _CartQuantityControl(
                        value: item.quantity,
                        onChanged: (quantity) => cart.updateQuantity(
                          product.id,
                          item.selectedVariant,
                          quantity,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CartQuantityControl extends StatelessWidget {
  const _CartQuantityControl({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: () => onChanged(value - 1),
            icon: const Icon(Icons.remove_rounded, size: 16),
          ),
          Text('$value', style: const TextStyle(fontWeight: FontWeight.w700)),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: () => onChanged(value + 1),
            icon: const Icon(Icons.add_rounded, size: 16),
          ),
        ],
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  const _CartSummary({required this.onCheckout});

  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final auth = context.watch<AuthProvider>();
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border(
            top: BorderSide(
              color: scheme.outlineVariant.withValues(alpha: 0.4),
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SummaryRow(label: 'Subtotal', value: '${AppConfig.currencySymbol}${cart.subtotal.toStringAsFixed(2)}'),
            const SizedBox(height: 4),
            _SummaryRow(
              label: 'Delivery Charge',
              value: cart.deliveryCharge == 0
                  ? 'FREE'
                  : '${AppConfig.currencySymbol}${cart.deliveryCharge.toStringAsFixed(2)}',
              highlight: cart.deliveryCharge == 0,
            ),
            if (cart.b2g1Discount > 0) ...[
              const SizedBox(height: 4),
              _SummaryRow(
                label: 'B2G1 Discount',
                value: '-${AppConfig.currencySymbol}${cart.b2g1Discount.toStringAsFixed(2)}',
                highlight: true,
              ),
            ],
            const Divider(height: 16),
            _SummaryRow(
              label: 'Total',
              value: '${AppConfig.currencySymbol}${cart.total.toStringAsFixed(2)}',
              isTotal: true,
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: auth.isAuthenticated ? onCheckout : () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: scheme.surface,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    title: const Text('Login Required'),
                    content: const Text(
                      'Please login or register to proceed with checkout.',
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
              },
              child: auth.isAuthenticated
                  ? const Text('Proceed to Checkout')
                  : const Text('Login to Checkout'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.highlight = false,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool highlight;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w400,
            color: highlight
                ? AppColors.success
                : isTotal
                    ? null
                    : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 17 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
