import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/responsive/breakpoints.dart';
import '../../../data/mock/mock_data.dart';
import '../../catalog/models/product.dart';
import '../../catalog/providers/catalog_provider.dart';
import '../../home/widgets/product_card.dart';

class ProductListArgs {
  const ProductListArgs({
    this.category,
    this.title,
    this.flashSaleOnly = false,
    this.trendingOnly = false,
    this.featuredOnly = false,
    this.azadiSaleOnly = false,
    this.initialQuery = '',
  });

  final String? category;
  final String? title;
  final bool flashSaleOnly;
  final bool trendingOnly;
  final bool featuredOnly;
  final bool azadiSaleOnly;
  final String initialQuery;
}

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({
    super.key,
    this.title = 'Shop',
    this.category,
    this.featuredOnly = false,
    this.sort = SortOption.popularity,
    this.args,
    this.initialQuery = '',
  });

  final String title;
  final String? category;
  final bool featuredOnly;
  final SortOption sort;
  final ProductListArgs? args;
  final String initialQuery;

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    final query = widget.initialQuery.isNotEmpty
        ? widget.initialQuery
        : widget.args?.initialQuery ?? '';
    if (query.isNotEmpty) {
      _searchController.text = query;
      _query = query;
    }
    _searchController.addListener(() {
      setState(() => _query = _searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Product> get _results {
    var list = widget.category == null
        ? List<Product>.from(MockData.products)
        : MockData.productsByCategory(widget.category!);

    if (widget.args != null) {
      final args = widget.args!;
      if (args.flashSaleOnly) {
        list = list.where((p) => p.discountPercent >= 30).toList();
      }
      if (args.trendingOnly) {
        list = list.where((p) => p.rating >= 4.5).toList();
      }
      if (args.featuredOnly) {
        list = list.where((p) => p.isFeatured).toList();
      }
      if (args.azadiSaleOnly) {
        list = list.where((p) => p.isAzadiSale).toList();
      }
    } else if (widget.featuredOnly) {
      list = list.where((p) => p.isFeatured).toList();
    }

    if (_query.trim().isNotEmpty) {
      final q = _query.trim().toLowerCase();
      list = list
          .where((p) =>
              p.name.toLowerCase().contains(q) ||
              p.description.toLowerCase().contains(q))
          .toList();
    }

    switch (widget.sort) {
      case SortOption.priceLowToHigh:
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceHighToLow:
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.rating:
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.newest:
        list.sort((a, b) => b.id.compareTo(a.id));
        break;
      case SortOption.popularity:
        list.sort((a, b) => (b.isFeatured ? 1 : 0).compareTo(a.isFeatured ? 1 : 0));
        break;
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogProvider>();
    final results = _results;

    return GradientScaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          if (_showFilters)
            _FilterPanel(
              onClose: () => setState(() => _showFilters = false),
            ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'No products found',
                    message:
                        'Try adjusting your search or clearing the filters.',
                  )
                : Builder(
                    builder: (context) {
                      final controller = ScrollController();
                      return Scrollbar(
                        controller: controller,
                        thumbVisibility: true,
                        child: CustomScrollView(
                          controller: controller,
                          slivers: [
                            SliverPadding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              sliver: SliverGrid(
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: Breakpoints.gridColumns(
                                    MediaQuery.of(context).size.width,
                                  ),
                                  mainAxisSpacing: 12,
                                  crossAxisSpacing: 12,
                                  childAspectRatio: 0.72,
                                ),
                                delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                    final product = results[index];
                                    return ProductCard(
                                      product: product,
                                      onTap: () =>
                                          context.push('/product/${product.id}'),
                                    );
                                  },
                                  childCount: results.length,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          _SortBar(
            onSort: (option) {
              catalog.setSort(option);
              setState(() {});
            },
          ),
        ],
      ),
    );
  }
}

class _FilterPanel extends StatelessWidget {
  const _FilterPanel({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.surfaceLight,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: MockData.categories.map((category) {
                return FilterChip(
                  label: Text(category.name),
                  selected: false,
                  onSelected: (_) {},
                );
              }).toList(),
            ),
          ),
          TextButton.icon(
            onPressed: onClose,
            icon: const Icon(Icons.close_rounded),
            label: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _SortBar extends StatelessWidget {
  const _SortBar({required this.onSort});

  final ValueChanged<SortOption> onSort;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.surfaceLight,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
      ),
      child: Row(
        children: [
          Text(
            'Sort by:',
            style: TextStyle(
              fontSize: 13,
              color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: SortOption.values.map((option) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(_label(option)),
                      selected: false,
                      onSelected: (_) => onSort(option),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _label(SortOption option) {
    switch (option) {
      case SortOption.popularity:
        return 'Most Popular';
      case SortOption.priceLowToHigh:
        return 'Price: Low to High';
      case SortOption.priceHighToLow:
        return 'Price: High to Low';
      case SortOption.rating:
        return 'Top Rated';
      case SortOption.newest:
        return 'Newest';
    }
  }
}
