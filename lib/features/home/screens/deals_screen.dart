import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/breakpoints.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';
import '../../../data/mock/mock_data.dart';
import '../../catalog/models/product.dart';
import '../../home/widgets/product_card.dart';

class DealsScreen extends StatefulWidget {
  const DealsScreen({super.key});

  @override
  State<DealsScreen> createState() => _DealsScreenState();
}

class _DealsScreenState extends State<DealsScreen> {
  int _discountFilter = 0;
  bool _sortByHighest = true;
  bool _showActive = true;

  List<Product> get _filteredProducts {
    var deals = _showActive ? MockData.activeDeals : MockData.pastDeals;
    var list = deals.map((d) {
      return MockData.products.firstWhere(
        (p) => p.id == d.productId,
        orElse: () => MockData.products.first,
      );
    }).toList();

    if (_discountFilter > 0) {
      list = list.where((p) => p.discountPercent >= _discountFilter).toList();
    }
    list.sort((a, b) => _sortByHighest
        ? b.discountPercent.compareTo(a.discountPercent)
        : a.discountPercent.compareTo(b.discountPercent));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final products = _filteredProducts;

    return GradientScaffold(
      appBar: AppBar(title: const Text("Today's Deals")),
      body: ResponsiveContent(
        maxWidth: 1200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CountdownBanner(isDark: isDark),
            const SizedBox(height: 16),
            Row(
              children: [
                _FilterChip(
                  label: 'Active',
                  selected: _showActive,
                  onTap: () => setState(() => _showActive = true),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Past',
                  selected: !_showActive,
                  onTap: () => setState(() => _showActive = false),
                ),
                const Spacer(),
                _FilterChip(
                  label: '30%+',
                  selected: _discountFilter == 30,
                  onTap: () => setState(() => _discountFilter = _discountFilter == 30 ? 0 : 30),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: '50%+',
                  selected: _discountFilter == 50,
                  onTap: () => setState(() => _discountFilter = _discountFilter == 50 ? 0 : 50),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () => setState(() => _sortByHighest = !_sortByHighest),
                  icon: Icon(
                    _sortByHighest
                        ? Icons.arrow_downward_rounded
                        : Icons.arrow_upward_rounded,
                    size: 18,
                  ),
                  label: Text(_sortByHighest ? 'Highest First' : 'Lowest First'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: products.isEmpty
                  ? Center(
                      child: Text(
                        'No deals match your filter.',
                        style: TextStyle(color: AppColors.textMutedLight),
                      ),
                    )
                  : GridView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: Breakpoints.gridColumns(
                          MediaQuery.of(context).size.width,
                        ),
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.72,
                      ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return ProductCard(
                          product: product,
                          onTap: () => context.push('/product/${product.id}'),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountdownBanner extends StatefulWidget {
  const _CountdownBanner({required this.isDark});

  final bool isDark;

  @override
  State<_CountdownBanner> createState() => _CountdownBannerState();
}

class _CountdownBannerState extends State<_CountdownBanner> {
  late Timer _timer;
  late DateTime _endTime;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _endTime = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      23,
      59,
      59,
    );
    _updateRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateRemaining());
  }

  void _updateRemaining() {
    final now = DateTime.now();
    final diff = _endTime.difference(now);
    if (diff.isNegative) {
      setState(() => _remaining = Duration.zero);
    } else {
      setState(() => _remaining = diff);
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String get _timeString {
    final hours = _remaining.inHours.toString().padLeft(2, '0');
    final minutes = (_remaining.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (_remaining.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.15),
            AppColors.secondary.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.local_fire_department_rounded, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Today's Deals",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: widget.isDark ? AppColors.textDark : AppColors.textLight,
                  ),
                ),
                Text(
                  'Ends in $_timeString',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.bolt_rounded, size: 16),
            label: const Text('Up to 50% OFF'),
            style: TextButton.styleFrom(
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return FilterChip(
      selected: selected,
      onSelected: (_) => onTap(),
      label: Text(label),
      backgroundColor: isDark ? AppColors.cardDark : Colors.white,
      selectedColor: AppColors.primary.withValues(alpha: 0.12),
      checkmarkColor: AppColors.primary,
      side: BorderSide(
        color: selected
            ? AppColors.primary.withValues(alpha: 0.4)
            : (isDark ? AppColors.borderDark : AppColors.borderLight),
      ),
    );
  }
}
