import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';
import '../../auth/providers/auth_provider.dart';
import '../models/order.dart';
import '../providers/order_provider.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrderProvider>().orders.firstWhere(
          (o) => o.id == orderId,
          orElse: () => throw Exception('Order not found'),
        );
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final auth = context.watch<AuthProvider>();

    return GradientScaffold(
      appBar: AppBar(title: Text('Order ${order.id}')),
      body: ResponsiveContent(
        maxWidth: 900,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _StatusHeader(order: order, isDark: isDark),
              const SizedBox(height: 16),
              _Actions(order: order, isDark: isDark, auth: auth),
              const SizedBox(height: 20),
              _ItemsCard(order: order, isDark: isDark),
              const SizedBox(height: 16),
              _ShippingCard(order: order, isDark: isDark),
              const SizedBox(height: 16),
              _PaymentCard(order: order, isDark: isDark),
              const SizedBox(height: 16),
              _SummaryCard(order: order, isDark: isDark),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusHeader extends StatelessWidget {
  const _StatusHeader({required this.order, required this.isDark});

  final Order order;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final statusColor = _colorFor(order.status);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: statusColor.withValues(alpha: 0.25)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(_iconFor(order.status), color: statusColor, size: 22),
              const SizedBox(width: 10),
              Text(
                order.status.label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: statusColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            DateFormat('MMM d, yyyy • h:mm a').format(order.placedAt),
            style: TextStyle(
              fontSize: 12,
              color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
            ),
          ),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.order, required this.isDark, required this.auth});

  final Order order;
  final bool isDark;
  final AuthProvider auth;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<OrderProvider>();
    final actions = <Widget>[];

    if (order.status == OrderStatus.pending || order.status == OrderStatus.confirmed) {
      actions.add(
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _showCancelDialog(context, provider, order.id),
            icon: const Icon(Icons.cancel_rounded, size: 18),
            label: const Text('Cancel Order'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.error,
              side: const BorderSide(color: AppColors.error),
            ),
          ),
        ),
      );
    }

    if (order.status == OrderStatus.delivered) {
      actions.add(
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _showReturnDialog(context, provider, order.id),
            icon: const Icon(Icons.assignment_return_rounded, size: 18),
            label: const Text('Return Order'),
          ),
        ),
      );
    }

    if (order.status == OrderStatus.returned) {
      actions.add(
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.account_balance_wallet_rounded, size: 18),
            label: const Text('Track Refund'),
          ),
        ),
      );
    }

    if (order.status == OrderStatus.shipped) {
      actions.add(
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () => _showTrackingDialog(context),
            icon: const Icon(Icons.local_shipping_rounded, size: 18),
            label: const Text('Track Order'),
          ),
        ),
      );
    }

    if (actions.isEmpty) {
      actions.add(
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.help_outline_rounded, size: 18),
            label: const Text('Contact Support'),
          ),
        ),
      );
    }

    return Column(
      children: actions.map((w) => Padding(padding: const EdgeInsets.only(bottom: 10), child: w)).toList(),
    );
  }

  void _showCancelDialog(BuildContext context, OrderProvider provider, String orderId) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel Order'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Reason for cancellation',
            hintText: 'Please tell us why',
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                provider.cancelOrder(orderId, controller.text.trim());
                Navigator.pop(ctx);
              }
            },
            child: const Text('Cancel Order'),
          ),
        ],
      ),
    );
  }

  void _showReturnDialog(BuildContext context, OrderProvider provider, String orderId) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Return Order'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Reason for return',
            hintText: 'Please tell us why',
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                provider.requestReturn(orderId, controller.text.trim());
                Navigator.pop(ctx);
              }
            },
            child: const Text('Request Return'),
          ),
        ],
      ),
    );
  }

  void _showTrackingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Track Order'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TrackingRow(icon: Icons.inventory_2_outlined, label: 'Order Confirmed', time: '2 days ago'),
            const SizedBox(height: 12),
            _TrackingRow(icon: Icons.shopping_bag_outlined, label: 'Packed', time: '1 day ago'),
            const SizedBox(height: 12),
            _TrackingRow(icon: Icons.local_shipping_rounded, label: 'Out for Delivery', time: 'Today, 9:00 AM'),
            const SizedBox(height: 12),
            _TrackingRow(icon: Icons.home_rounded, label: 'Delivered', time: 'Expected by 6 PM'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }
}

class _TrackingRow extends StatelessWidget {
  const _TrackingRow({required this.icon, required this.label, required this.time});

  final IconData icon;
  final String label;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(child: Text(label, style: const TextStyle(fontSize: 14))),
        Text(time, style: TextStyle(fontSize: 12, color: AppColors.textMutedLight)),
      ],
    );
  }
}

class _ItemsCard extends StatelessWidget {
  const _ItemsCard({required this.order, required this.isDark});

  final Order order;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Items', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ...order.items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.shopping_bag_rounded, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      if (item.variant != null && item.variant!.isNotEmpty)
                        Text(
                          item.variant!,
                          style: TextStyle(fontSize: 12, color: scheme.outline),
                        ),
                    ],
                  ),
                ),
                Text('x${item.quantity}', style: TextStyle(fontSize: 13, color: scheme.outline)),
                const SizedBox(width: 12),
                Text(
                  '\$${item.subtotal.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

class _ShippingCard extends StatelessWidget {
  const _ShippingCard({required this.order, required this.isDark});

  final Order order;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 18, color: scheme.primary),
              const SizedBox(width: 8),
              Text('Shipping Address', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            order.shippingAddress.fullName,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          Text(
            order.shippingAddress.summary,
            style: TextStyle(fontSize: 13, color: scheme.outline),
          ),
          Text(
            '${order.shippingAddress.city}, ${order.shippingAddress.state} ${order.shippingAddress.zip}',
            style: TextStyle(fontSize: 13, color: scheme.outline),
          ),
        ],
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({required this.order, required this.isDark});

  final Order order;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Icon(Icons.payment_rounded, size: 18, color: scheme.primary),
          const SizedBox(width: 8),
          Text('Payment Method', style: Theme.of(context).textTheme.titleMedium),
          const Spacer(),
          Text(
            order.paymentMethod.label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.order, required this.isDark});

  final Order order;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Summary', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          _SummaryRow(label: 'Subtotal', value: order.subtotal),
          _SummaryRow(label: 'Shipping', value: order.shipping, isFree: order.shipping == 0),
          _SummaryRow(label: 'Delivery Charge', value: order.deliveryCharge),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              Text(
                '\$${order.total.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value, this.isFree = false});

  final String label;
  final double value;
  final bool isFree;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurfaceVariant)),
          isFree
              ? const Text('FREE', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.success))
              : Text('\$${value.toStringAsFixed(2)}', style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}

Color _colorFor(OrderStatus status) => switch (status) {
      OrderStatus.pending => AppColors.warning,
      OrderStatus.confirmed => AppColors.primary,
      OrderStatus.shipped => AppColors.primary,
      OrderStatus.delivered => AppColors.success,
      OrderStatus.canceled => AppColors.error,
      OrderStatus.returned => AppColors.error,
      OrderStatus.refunded => AppColors.success,
    };

IconData _iconFor(OrderStatus status) => switch (status) {
      OrderStatus.pending => Icons.schedule_rounded,
      OrderStatus.confirmed => Icons.verified_rounded,
      OrderStatus.shipped => Icons.local_shipping_rounded,
      OrderStatus.delivered => Icons.check_circle_rounded,
      OrderStatus.canceled => Icons.cancel_rounded,
      OrderStatus.returned => Icons.assignment_return_rounded,
      OrderStatus.refunded => Icons.account_balance_wallet_rounded,
    };
