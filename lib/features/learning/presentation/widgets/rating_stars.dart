import 'package:flutter/material.dart';

/// Read-only when `onChanged` is null.
class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.value,
    this.onChanged,
    this.size = 32,
  });

  final int value;
  final ValueChanged<int>? onChanged;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var star = 1; star <= 5; star++)
          IconButton(
            iconSize: size,
            visualDensity: VisualDensity.compact,
            onPressed: onChanged == null ? null : () => onChanged!(star),
            tooltip: '$star',
            icon: Icon(
              star <= value ? Icons.star : Icons.star_border,
              color: Colors.amber.shade700,
            ),
          ),
      ],
    );
  }
}
