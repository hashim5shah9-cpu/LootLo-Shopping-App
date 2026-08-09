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
                          itemCount: cart.items.length + 1,
                          separatorBuilder: (_, _) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return _PromoCodeCard();
                            }
                            final item = cart.items[index - 1];
                            return FadeInWidget(
                              delay: Duration(milliseconds: 60 * (index - 1)),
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
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppImage(
            imageUrl: product.images.first,
            width: 84,
            height: 84,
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
                    item.selectedVariant,
                    style: TextStyle(fontSize: 12, color: scheme.outline),
                  ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: PriceText(price: item.product.price, size: 15),
                    ),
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
              label: 'Shipping',
              value: cart.shipping == 0
                  ? 'FREE'
                  : '${AppConfig.currencySymbol}${cart.shipping.toStringAsFixed(2)}',
              highlight: cart.shipping == 0,
            ),
            const SizedBox(height: 4),
            _SummaryRow(
                label: 'Tax',
                value: '${AppConfig.currencySymbol}${cart.tax.toStringAsFixed(2)}'),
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
