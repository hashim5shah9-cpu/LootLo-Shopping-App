import 'package:flutter/material.dart';

import '../utils/utils.dart';

class PriceText extends StatelessWidget {
  const PriceText({
    super.key,
    required this.price,
    this.originalPrice,
    this.size = 16,
    this.bold = true,
    this.color,
    this.originalColor,
  });

  final double price;
  final double? originalPrice;
  final double size;
  final bool bold;
  final Color? color;
  final Color? originalColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final primaryColor = color ?? scheme.primary;
    final mutedColor = originalColor ?? scheme.outline;
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            Formatters.currency(price),
            style: TextStyle(
              fontSize: size,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
              color: primaryColor,
            ),
          ),
          if (originalPrice != null && originalPrice! > price) ...[
            const SizedBox(width: 6),
            Text(
              Formatters.currency(originalPrice!),
              style: TextStyle(
                fontSize: size - 3,
                color: mutedColor,
                decoration: TextDecoration.lineThrough,
                decorationColor: mutedColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
