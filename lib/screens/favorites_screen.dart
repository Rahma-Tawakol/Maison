import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_styles.dart';
import '../../data/app_state.dart';
import '../../widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  final AppState appState;

  const FavoritesScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    // Retrieves the current list of favorites from the global app state.
    final favorites = appState.favorites;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER ---
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Wishlist', style: AppTextStyles.displayLarge),
                  Text(
                    '${favorites.length} saved ${favorites.length == 1 ? 'piece' : 'pieces'}',
                    style: AppTextStyles.bodyMedium,
                  ),
                ],
              ),
            ),

            const Divider(color: AppColors.divider, height: 1),
            const SizedBox(height: AppSpacing.lg),

            // --- FAVORITES GRID ---
            Expanded(
              child: favorites.isEmpty
                  ? _buildEmptyState() // UI displayed when no items are in the wishlist.
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        0,
                        AppSpacing.lg,
                        AppSpacing.lg,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount:
                            2, // Reuses the 2-column grid layout from Home.
                        crossAxisSpacing: AppSpacing.md,
                        mainAxisSpacing: AppSpacing.md,
                        childAspectRatio: 0.78,
                      ),
                      itemCount: favorites.length,
                      itemBuilder: (_, index) {
                        return ProductCard(
                          product: favorites[index],
                          appState: appState,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for the "Empty Wishlist" state.
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.favorite_border_rounded,
            size: 64,
            color: AppColors.textHint,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No saved items yet',
            style: AppTextStyles.headingSmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Tap the heart icon on any product.',
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}
