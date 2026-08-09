import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../models/home_models.dart';

class CategoryGrid extends StatefulWidget {
  const CategoryGrid({super.key, required this.categories, this.onTap});

  final List<HomeCategory> categories;
  final void Function(HomeCategory category)? onTap;

  @override
  State<CategoryGrid> createState() => _CategoryGridState();
}

class _CategoryGridState extends State<CategoryGrid>
    with TickerProviderStateMixin {
  late AnimationController _staggerController;

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  static const _categoryGradients = [
    [Color(0xFFFF6D00), Color(0xFFFF9100)],
    [Color(0xFFFF1744), Color(0xFFFF5252)],
    [Color(0xFFFFAB00), Color(0xFFFFD740)],
    [Color(0xFFFF6D00), Color(0xFFFFAB40)],
    [Color(0xFFE65100), Color(0xFFFF9100)],
    [Color(0xFFFF3D00), Color(0xFFFF6E40)],
    [Color(0xFFFFAB00), Color(0xFFFFE57F)],
    [Color(0xFFFF6D00), Color(0xFFFFC107)],
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width < 400 ? 4 : 8;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 16,
            crossAxisSpacing: 12,
            childAspectRatio: 0.82,
          ),
          itemCount: widget.categories.length,
          itemBuilder: (context, index) {
            final category = widget.categories[index];
            final gradient = _categoryGradients[index % _categoryGradients.length];

            final animationInterval = (index * 0.1).clamp(0.0, 0.7);
            final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(
                parent: _staggerController,
                curve: Interval(
                  animationInterval,
                  (animationInterval + 0.4).clamp(0.0, 1.0),
                  curve: Curves.elasticOut,
                ),
              ),
            );

            return AnimatedBuilder(
              animation: animation,
              builder: (context, child) {
                return Transform.scale(
                  scale: animation.value,
                  child: child,
                );
              },
              child: _CategoryItem(
                category: category,
                gradient: gradient,
                isDark: isDark,
                onTap: () => widget.onTap?.call(category),
              ),
            );
          },
        );
      },
    );
  }
}

class _CategoryItem extends StatefulWidget {
  const _CategoryItem({
    required this.category,
    required this.gradient,
    required this.isDark,
    required this.onTap,
  });

  final HomeCategory category;
  final List<Color> gradient;
  final bool isDark;
  final VoidCallback onTap;

  @override
  State<_CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<_CategoryItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _pressScale;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _pressScale = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _pressController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _pressController.forward(),
      onTapUp: (_) {
        _pressController.reverse();
        widget.onTap();
      },
      onTapCancel: () => _pressController.reverse(),
      child: AnimatedBuilder(
        animation: _pressScale,
        builder: (context, child) {
          return Transform.scale(
            scale: _pressScale.value,
            child: child,
          );
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 58,
              height: 58,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: widget.gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: widget.gradient[0].withValues(alpha: 0.4),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Text(
                widget.category.icon,
                style: const TextStyle(fontSize: 26),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.category.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: widget.isDark ? AppColors.textDark : AppColors.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
