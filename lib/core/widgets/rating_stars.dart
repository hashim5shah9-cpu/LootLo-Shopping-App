import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.rating,
    this.size = 16,
    this.count,
    this.showCount = true,
  });

  final double rating;
  final double size;
  final int? count;
  final bool showCount;

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.outline;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (i) {
          final IconData icon;
          if (rating >= i + 1) {
            icon = Icons.star_rounded;
          } else if (rating >= i + 0.5) {
            icon = Icons.star_half_rounded;
          } else {
            icon = Icons.star_outline_rounded;
          }
          return Icon(icon, size: size, color: const Color(0xFFFFB74D));
        }),
        if (showCount && count != null) ...[
          const SizedBox(width: 6),
          Text(
            '($count)',
            style: TextStyle(fontSize: size - 3, color: muted),
          ),
        ],
      ],
    );
  }
}
