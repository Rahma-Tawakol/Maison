import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class CartBadge extends StatelessWidget {
  final int count;
  final bool active;

  const CartBadge({
    super.key,
    required this.count,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior:
          Clip.none, // Allows the badge to float outside the icon's bounds.
      children: [
        // The base icon (outlined when inactive, filled when active).
        Icon(
          active ? Icons.shopping_bag_rounded : Icons.shopping_bag_outlined,
        ),

        // Only show the badge if there are items in the cart.
        if (count > 0)
          Positioned(
            top: -6, // Positioned slightly above and to the right of the icon.
            right: -8,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                color: AppColors.badge,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: Text(
                '$count',
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: AppColors.badgeText,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
