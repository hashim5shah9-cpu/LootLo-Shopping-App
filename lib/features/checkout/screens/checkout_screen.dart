import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/config/app_config.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';
import '../../auth/providers/auth_provider.dart';
import '../../cart/providers/cart_provider.dart';
import '../../rewards/providers/rewards_provider.dart';
import '../models/address.dart';
import '../models/order.dart';
import '../providers/order_provider.dart';
import '../widgets/checkout_widgets.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  Address? _selectedAddress;
  PaymentMethod _paymentMethod = PaymentMethod.cod;
  bool _placing = false;
  int _coinsToRedeem = 0;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final orders = context.watch<OrderProvider>();
    final auth = context.watch<AuthProvider>();
    final rewards = context.watch<RewardsProvider>();
    final addresses = orders.addresses;

    final coinDiscount = _coinsToRedeem > 0
        ? ((_coinsToRedeem / 100).floor() * 10).toDouble()
        : 0.0;
    final newTotal = (cart.total - coinDiscount).clamp(0.0, cart.total);

    if (cart.isEmpty) {
      return GradientScaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: const EmptyState(
          icon: Icons.shopping_cart_outlined,
          title: 'Your cart is empty',
          message: 'Add products to your cart before checking out.',
        ),
      );
    }

    final defaultAddress = addresses.isNotEmpty
        ? addresses.firstWhere(
            (a) => a.isDefault,
            orElse: () => addresses.first,
          )
        : null;

    return GradientScaffold(
      appBar: AppBar(title: const Text('Checkout')),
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
                  _CheckoutSectionTitle(
                    icon: Icons.location_on_outlined,
                    title: 'Delivery Address',
                    trailing: TextButton(
                      onPressed: () async {
                        final address = await context.push<Address>('/address-form');
                        if (address != null) setState(() => _selectedAddress = address);
                      },
                      child: const Text('Add New'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (addresses.isEmpty)
                    AddAddressButton(
                      onTap: () async {
                        final address = await context.push<Address>('/address-form');
                        if (address != null) setState(() => _selectedAddress = address);
                      },
                    )
                  else
                    ...addresses.map((address) {
                      final selected = address.id ==
                          (_selectedAddress?.id ?? defaultAddress?.id);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: AddressCard(
                          address: address,
                          selected: selected,
                          onTap: () => setState(() => _selectedAddress = address),
                        ),
                      );
                  }),
                  const SizedBox(height: 16),
                  _CoinRedemptionSection(
                    rewards: rewards,
                    coinsToRedeem: _coinsToRedeem,
                    onRedeemChanged: (value) {
                      setState(() => _coinsToRedeem = value);
                    },
                  ),
                  const SizedBox(height: 16),
                  const _CheckoutSectionTitle(
                    icon: Icons.payment_rounded,
                    title: 'Payment Method',
                  ),
                  const SizedBox(height: 8),
                  ...PaymentMethod.values.map((method) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: PaymentCard(
                        method: method,
                        selected: _paymentMethod == method,
                        onTap: () => setState(() => _paymentMethod = method),
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  const _CheckoutSectionTitle(
                    icon: Icons.receipt_long_outlined,
                    title: 'Order Summary',
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        for (final item in cart.items)
                          if (!item.isFreeGift)
                            _SummaryItemRow(
                              name: item.product.name,
                              quantity: item.quantity,
                              price: item.subtotal,
                              variant: item.selectedVariant,
                            ),
                        if (cart.b2g1Discount > 0)
                          _SummaryItemRow(
                            name: 'B2G1 Free Product',
                            quantity: 1,
                            price: -cart.b2g1Discount,
                            variant: 'FREE',
                          ),
                        const Divider(height: 24),
                         _SummaryRow(label: 'Subtotal', value: cart.subtotal),
                         _SummaryRow(
                           label: 'Delivery Charge',
                           value: cart.deliveryCharge,
                           highlight: cart.deliveryCharge == 0,
                         ),
                        if (cart.b2g1Discount > 0)
                          _SummaryRow(
                            label: 'B2G1 Discount',
                            value: -cart.b2g1Discount,
                            highlight: true,
                          ),
                        if (_coinsToRedeem > 0)
                          _SummaryRow(
                            label: 'Coin Discount',
                            value: -coinDiscount,
                            highlight: true,
                          ),
                        const Divider(height: 24),
                        _SummaryRow(
                          label: 'Total',
                          value: newTotal,
                          isTotal: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      size: 20,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${cart.itemCount} item${cart.itemCount == 1 ? '' : 's'} in cart',
                          style: TextStyle(
                            fontSize: 13,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          '${AppConfig.currencySymbol}${cart.total.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: _placing
                      ? null
                      : () async {
                          if (!auth.isAuthenticated) {
                            _showLoginDialog(context);
                            return;
                          }
                          final address = _selectedAddress ?? defaultAddress;
                          if (address == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please add a delivery address'),
                              ),
                            );
                            return;
                          }
                          final rewardsProvider = context.read<RewardsProvider>();
                          setState(() => _placing = true);
                          await Future.delayed(const Duration(milliseconds: 1200));
                          if (!mounted) return;
                          
                          final coinDiscount = _coinsToRedeem > 0
                              ? ((_coinsToRedeem / 100).floor() * 10).toDouble()
                              : 0.0;
                          final discountedTotal = cart.total - coinDiscount;
                          
                          if (_coinsToRedeem > 0) {
                            await rewardsProvider.redeemCoins(_coinsToRedeem);
                          }
                          
                          orders.placeOrder(
                            items: cart.toOrderItems(),
                            subtotal: cart.subtotal,
                            shipping: cart.shipping,
                             deliveryCharge: cart.deliveryCharge,
                            total: discountedTotal,
                            paymentMethod: _paymentMethod,
                            address: address,
                          );
                          cart.clear();
                          if (context.mounted) context.go('/order-confirmation');
                        },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: _placing
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Place Order',
                          style: TextStyle(
                            fontSize: 16,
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
  }

  void _showLoginDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: const Icon(
          Icons.login_rounded,
          size: 40,
          color: AppColors.primary,
        ),
        title: const Text('Login Required'),
        content: const Text(
          'Please log in or create an account to place an order.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              context.go('/login');
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }
}

class _CheckoutSectionTitle extends StatelessWidget {
  const _CheckoutSectionTitle({
    required this.icon,
    required this.title,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const Spacer(),
        if (trailing != null) ...[trailing!],
      ],
    );
  }
}

class _SummaryItemRow extends StatelessWidget {
  const _SummaryItemRow({
    required this.name,
    required this.quantity,
    required this.price,
    this.variant,
  });

  final String name;
  final int quantity;
  final double price;
  final String? variant;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14),
                ),
                if (variant != null && variant!.isNotEmpty)
                  Text(
                    variant!,
                    style: TextStyle(fontSize: 12, color: scheme.outline),
                  ),
              ],
            ),
          ),
          Text('x$quantity',
              style: TextStyle(fontSize: 13, color: scheme.outline)),
          const SizedBox(width: 12),
          Text(
            '${AppConfig.currencySymbol}${price.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ],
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
  final double value;
  final bool highlight;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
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
            '${AppConfig.currencySymbol}${value.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isTotal ? 17 : 14,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              color: highlight ? AppColors.success : null,
            ),
          ),
        ],
      ),
    );
  }
}
class _CoinRedemptionSection extends StatelessWidget {
  const _CoinRedemptionSection({
    required this.rewards,
    required this.coinsToRedeem,
    required this.onRedeemChanged,
  });

  final RewardsProvider rewards;
  final int coinsToRedeem;
  final ValueChanged<int> onRedeemChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final redeemableCoins = rewards.redeemableCoins;

    if (redeemableCoins <= 0) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.monetization_on_outlined,
              color: AppColors.primary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Earn coins by claiming daily rewards',
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? AppColors.textDark : AppColors.textLight,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final discountPkr = (coinsToRedeem / 100).floor() * 10;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.08),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.monetization_on_rounded,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Use Coins',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.textDark : AppColors.textLight,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  ' coins available',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '100 coins = Rs. 10 discount',
            style: TextStyle(
              fontSize: 13,
              color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: coinsToRedeem.toDouble(),
                  min: 0,
                  max: redeemableCoins.toDouble(),
                  divisions: redeemableCoins > 0 ? redeemableCoins ~/ 100 : 1,
                  label: ' coins',
                  onChanged: (value) {
                    final rounded = (value ~/ 100) * 100;
                    onRedeemChanged(rounded);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: discountPkr > 0
                      ? AppColors.success.withValues(alpha: 0.1)
                      : (isDark ? AppColors.cardDarkElevated : AppColors.surfaceLight),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  discountPkr > 0
                      ? '-Rs. '
                      : 'Rs. 0',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: discountPkr > 0
                        ? AppColors.success
                        : (isDark ? AppColors.textMutedDark : AppColors.textMutedLight),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
