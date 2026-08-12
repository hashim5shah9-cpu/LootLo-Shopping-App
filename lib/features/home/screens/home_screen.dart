import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animations.dart';
import '../../../core/widgets/app_image.dart';
import '../../../core/widgets/responsive/responsive_layout.dart';
import '../../../core/widgets/responsive/responsive_grid.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/shimmer_box.dart';
import '../../../data/mock/mock_data.dart';
import '../../catalog/screens/product_list_screen.dart';
import '../../catalog/models/product.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/category_grid.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  bool _loading = true;
  bool _showFab = false;
  late AnimationController _staggerController;
  late AnimationController _fadeController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scrollController.addListener(_onScroll);

    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) {
        setState(() => _loading = false);
        _staggerController.forward();
        _fadeController.forward();
      }
    });
  }

  void _onScroll() {
    if (_scrollController.offset > 600 && !_showFab) {
      setState(() => _showFab = true);
    } else if (_scrollController.offset <= 600 && _showFab) {
      setState(() => _showFab = false);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _staggerController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark
              ? AppColors.darkBackgroundGradient
              : AppColors.lightBackgroundGradient,
        ),
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            _buildAppBar(isDark),
            SliverToBoxAdapter(
              child: RefreshIndicator(
                onRefresh: () async {
                  setState(() => _loading = true);
                  _staggerController.reset();
                  _fadeController.reset();
                  await Future.delayed(const Duration(milliseconds: 700));
                  if (mounted) {
                    setState(() => _loading = false);
                    _staggerController.forward();
                    _fadeController.forward();
                  }
                },
                child: ResponsiveContent(
                  child: _loading ? _buildSkeleton() : _buildContent(isDark),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _showFab
          ? FloatingActionButton(
              onPressed: () => _scrollController.animateTo(
                0,
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              ),
              child: const Icon(Icons.arrow_upward_rounded),
            )
          : null,
    );
  }

  Widget _buildAppBar(bool isDark) {
    return SliverAppBar(
      floating: true,
      snap: true,
      backgroundColor: Colors.transparent,
      title: Row(
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 800),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(
                scale: value,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.storefront_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      actions: [
        _AnimatedIcon(
          icon: Icons.notifications_none_rounded,
          isDark: isDark,
          onTap: () {},
          delay: 100,
        ),
        const SizedBox(width: 8),
        _AnimatedIcon(
          icon: Icons.monetization_on_rounded,
          isDark: isDark,
          onTap: () => context.push('/rewards'),
          delay: 150,
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildContent(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        FadeInWidget(
          delay: const Duration(milliseconds: 100),
          child: _SearchBar(),
        ),
        const SizedBox(height: 20),
        FadeInWidget(
          delay: const Duration(milliseconds: 200),
          child: RepaintBoundary(
            child: BannerCarousel(
              banners: MockData.banners,
              onBannerTap: (banner) {
                switch (banner.id) {
                  case 'b1':
                    context.push('/shop', extra: const ProductListArgs(flashSaleOnly: true, title: 'Flash Sale'));
                    break;
                  case 'b2':
                    context.push('/shop', extra: const ProductListArgs(title: 'New Season'));
                    break;
                  case 'b3':
                    context.push('/shop', extra: const ProductListArgs(title: 'Free Shipping'));
                    break;
                  case 'b4':
                    context.push('/azadi-sale');
                    break;
                }
              },
            ),
          ),
        ),
        const SizedBox(height: 28),
        FadeInWidget(
          delay: const Duration(milliseconds: 460),
          child: SectionHeader(
            title: 'Buy 2 Get 1 Free',
            actionLabel: 'View all',
            onAction: () => context.push('/b2g1'),
          ),
        ),
        const SizedBox(height: 12),
        FadeInWidget(
          delay: const Duration(milliseconds: 470),
          child: RepaintBoundary(
            child: _HorizontalProductList(products: MockData.b2g1Products),
          ),
        ),
        const SizedBox(height: 28),
        FadeInWidget(
          delay: const Duration(milliseconds: 400),
          child: SectionHeader(
            title: 'Flash Sale',
            actionLabel: 'View all',
            onAction: () => context.push(
              '/shop',
              extra: const ProductListArgs(flashSaleOnly: true, title: 'Flash Sale'),
            ),
          ),
        ),
        const SizedBox(height: 12),
        FadeInWidget(
          delay: const Duration(milliseconds: 450),
          child: RepaintBoundary(
            child: _HorizontalProductList(products: MockData.flashSale),
          ),
        ),
        const SizedBox(height: 28),
        FadeInWidget(
          delay: const Duration(milliseconds: 500),
          child: SectionHeader(title: 'Categories'),
        ),
        const SizedBox(height: 8),
        FadeInWidget(
          delay: const Duration(milliseconds: 510),
          child: RepaintBoundary(
            child: CategoryGrid(
              categories: MockData.categories,
              onTap: (category) => context.push(
                '/category/${category.name}',
                extra: ProductListArgs(
                  category: category.name,
                  title: category.name,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 28),
        FadeInWidget(
          delay: const Duration(milliseconds: 460),
          child: _AzadiBanner(),
        ),
        const SizedBox(height: 28),
        FadeInWidget(
          delay: const Duration(milliseconds: 500),
          child: SectionHeader(
            title: 'Trending Now',
            actionLabel: 'View all',
            onAction: () => context.push(
              '/shop',
              extra: const ProductListArgs(trendingOnly: true, title: 'Trending'),
            ),
          ),
        ),
        const SizedBox(height: 12),
        RepaintBoundary(
          child: _AnimatedProductGrid(
            products: MockData.trending,
            staggerDelay: const Duration(milliseconds: 100),
            startDelay: const Duration(milliseconds: 550),
          ),
        ),
        const SizedBox(height: 28),
        FadeInWidget(
          delay: const Duration(milliseconds: 650),
          child: SectionHeader(
            title: 'Recommended For You',
            actionLabel: 'View all',
            onAction: () => context.push(
              '/shop',
              extra: const ProductListArgs(featuredOnly: true, title: 'Recommended'),
            ),
          ),
        ),
        const SizedBox(height: 12),
        RepaintBoundary(
          child: _AnimatedProductGrid(
            products: MockData.featured,
            staggerDelay: const Duration(milliseconds: 100),
            startDelay: const Duration(milliseconds: 700),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSkeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShimmerBox(height: 170, width: double.infinity, borderRadius: 20),
        const SizedBox(height: 24),
        ShimmerBox(height: 22, width: 150),
        const SizedBox(height: 12),
        ShimmerBox(height: 90, width: double.infinity),
        const SizedBox(height: 24),
        ShimmerBox(height: 22, width: 150),
        const SizedBox(height: 12),
        ShimmerGrid(itemCount: 4),
      ],
    );
  }
}

class _AnimatedIcon extends StatelessWidget {
  final IconData icon;
  final bool isDark;
  final VoidCallback onTap;
  final int delay;

  const _AnimatedIcon({
    required this.icon,
    required this.isDark,
    required this.onTap,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + delay),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: child,
        );
      },
      child: IconButton(
        tooltip: '',
        onPressed: onTap,
        icon: Icon(
          icon,
          color: isDark ? AppColors.textDark : AppColors.textLight,
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () => _openSearch(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          gradient: isDark
              ? LinearGradient(
                  colors: [
                    AppColors.cardDark.withValues(alpha: 0.9),
                    AppColors.cardDarkElevated.withValues(alpha: 0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : LinearGradient(
                  colors: [
                    Colors.white,
                    const Color(0xFFFAFBFF),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isDark
                ? AppColors.borderDark.withValues(alpha: 0.6)
                : AppColors.borderLight,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.3)
                  : AppColors.primary.withValues(alpha: 0.08),
              blurRadius: isDark ? 8 : 16,
              offset: const Offset(0, 4),
            ),
            if (!isDark)
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.04),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.search_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Search products, brands...',
                style: TextStyle(
                  color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                  fontSize: 14,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.primary.withValues(alpha: 0.15)
                    : AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.tune_rounded,
                color: isDark ? AppColors.secondary : AppColors.primary,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openSearch(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const _SearchSheet(),
    );
  }
}

class _QuickChip extends StatelessWidget {
  const _QuickChip({required this.label, required this.isDark, required this.onTap});
  final String label;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label, style: const TextStyle(fontSize: 13)),
      onPressed: onTap,
      backgroundColor: isDark ? Colors.white10 : Colors.grey.shade100,
    );
  }
}

class _SearchSheet extends StatefulWidget {
  const _SearchSheet();

  @override
  State<_SearchSheet> createState() => _SearchSheetState();
}

class _SearchSheetState extends State<_SearchSheet> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  List<Product> _results = [];

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onSearch);
  }

  @override
  void dispose() {
    _controller.removeListener(_onSearch);
    _controller.dispose();
    super.dispose();
  }

  void _onSearch() {
    final q = _controller.text.trim().toLowerCase();
    setState(() {
      _query = q;
      if (q.isEmpty) {
        _results = [];
      } else {
        _results = MockData.products
            .where((p) =>
                p.name.toLowerCase().contains(q) ||
                p.description.toLowerCase().contains(q) ||
                p.category.toLowerCase().contains(q))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E2E) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(top: 12, bottom: 16),
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.black12,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Search products, brands...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _controller.clear();
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: isDark ? Colors.white10 : Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_query.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _QuickChip(
                      label: 'Electronics',
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        context.push('/shop', extra: const ProductListArgs(category: 'Electronics', title: 'Electronics'));
                      },
                    ),
                    _QuickChip(
                      label: 'Fashion',
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        context.push('/shop', extra: const ProductListArgs(category: 'Fashion', title: 'Fashion'));
                      },
                    ),
                    _QuickChip(
                      label: 'Flash Sale',
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        context.push('/shop', extra: const ProductListArgs(flashSaleOnly: true, title: 'Flash Sale'));
                      },
                    ),
                    _QuickChip(
                      label: 'Mobile',
                      isDark: isDark,
                      onTap: () {
                        Navigator.pop(context);
                        context.push('/shop', extra: const ProductListArgs(category: 'Mobile Accessories', title: 'Mobile Accessories'));
                      },
                    ),
                  ],
                ),
              )
            else if (_results.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off_rounded, size: 64, color: Colors.grey.shade400),
                      const SizedBox(height: 12),
                      Text(
                        'No results for "$_query"',
                        style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        itemCount: _results.length,
                        itemBuilder: (context, index) {
                          final product = _results[index];
                          return ListTile(
                            leading: product.images.isNotEmpty
                                ? AppImage(
                                    imageUrl: product.images.first,
                                    width: 48,
                                    height: 48,
                                    borderRadius: 8,
                                  )
                                : Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(Icons.shopping_bag_rounded, color: Colors.grey.shade400),
                                  ),
                            title: Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                            subtitle: Text(
                              'Rs ${product.price.toStringAsFixed(0)}${product.discountPercent > 0 ? '  -${product.discountPercent}%' : ''}',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            onTap: () {
                              Navigator.pop(context);
                              context.push('/product/${product.id}');
                            },
                          );
                        },
                      ),
                    ),
                    if (_results.length > 3)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              context.push('/shop', extra: ProductListArgs(initialQuery: _query, title: 'Search: $_query'));
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Text('View all ${_results.length} results'),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AzadiBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/azadi-sale'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF006400), Color(0xFF00A550), Color(0xFF006400)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF006400).withValues(alpha: 0.35),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text('🇵🇰', style: TextStyle(fontSize: 28)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Azadi Sale',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Up to 60% off | 14 Aug Special',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Shop Now',
                style: TextStyle(
                  color: Color(0xFF006400),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HorizontalProductList extends StatelessWidget {
  const _HorizontalProductList({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 265,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final product = products[index];
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: Duration(milliseconds: 400 + (index * 80)),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return Transform.translate(
                offset: Offset(0, 20 * (1 - value)),
                child: Opacity(
                  opacity: value,
                  child: child,
                ),
              );
            },
            child: SizedBox(
              width: 175,
              child: ProductCard(
                product: product,
                onTap: () => context.push('/product/${product.id}'),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AnimatedProductGrid extends StatelessWidget {
  final List<Product> products;
  final Duration staggerDelay;
  final Duration startDelay;

  const _AnimatedProductGrid({
    required this.products,
    this.staggerDelay = const Duration(milliseconds: 100),
    this.startDelay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveGrid(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        final delay = startDelay + staggerDelay * index;
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 500 + delay.inMilliseconds),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 30 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: child,
              ),
            );
          },
          child: ProductCard(
            product: product,
            onTap: () => context.push('/product/${product.id}'),
          ),
        );
      },
    );
  }
}
