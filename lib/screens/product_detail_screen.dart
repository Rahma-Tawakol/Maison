import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_styles.dart';
import '../../data/app_state.dart';
import '../../models/product.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  final AppState appState;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.appState,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  // Keeps track of which color/variant is currently selected.
  int _selectedVariantIndex = 0;

  // Current page in the image carousel.
  int _currentPage = 0;

  // Controller to programmatically change carousel pages.
  final PageController _pageController = PageController();

  // Helper getter for the currently selected variant.
  ProductVariant get _variant => widget.product.variants[_selectedVariantIndex];

  // Switches the displayed variant and resets the carousel to the first image.
  void _selectVariant(int index) {
    if (index == _selectedVariantIndex) return;
    setState(() {
      _selectedVariantIndex = index;
      _currentPage = 0;
    });
    _pageController.animateToPage(0,
        duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _pageController
        .dispose(); // Always dispose controllers to avoid memory leaks.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final images = _variant.images;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Scrollable area for product details.
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- IMAGE CAROUSEL AREA ---
                  Stack(
                    children: [
                      // Scrollable images.
                      SizedBox(
                        height: MediaQuery.of(context).size.width * 0.75,
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: images.isEmpty ? 1 : images.length,
                          onPageChanged: (i) =>
                              setState(() => _currentPage = i),
                          itemBuilder: (_, i) => Image.network(
                            images.isEmpty ? '' : images[i],
                            fit: BoxFit.cover,
                            // Uses errorBuilder to show a fallback icon if the URL fails.
                            errorBuilder: (c, e, s) => _placeholder(),
                          ),
                        ),
                      ),

                      // Floating action buttons (Back & Favorite).
                      SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _CircleButton(
                                onTap: () => Navigator.pop(context),
                                child: const Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    size: 16,
                                    color: AppColors.primary),
                              ),
                              _CircleButton(
                                onTap: () {
                                  widget.appState.toggleFavorite(product.id);
                                  setState(() {});
                                },
                                child: Icon(
                                  product.isFavorite
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  size: 18,
                                  color: product.isFavorite
                                      ? AppColors.secondary
                                      : AppColors.textHint,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Animated dot indicators for the carousel.
                      if (images.length > 1)
                        Positioned(
                          bottom: 14,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(images.length, (i) {
                              final active = i == _currentPage;
                              return GestureDetector(
                                onTap: () => _pageController.animateToPage(i,
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  width: active ? 22 : 8,
                                  height: 8,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 3),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? AppColors.primary
                                        : AppColors.primary.withOpacity(0.3),
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.full),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                    ],
                  ),

                  // --- PRODUCT INFORMATION AREA ---
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.category.toUpperCase(),
                            style: AppTextStyles.label.copyWith(
                                color: AppColors.secondary,
                                letterSpacing: 1.5)),
                        const SizedBox(height: AppSpacing.xs),
                        Text(product.name, style: AppTextStyles.displayLarge),
                        const SizedBox(height: AppSpacing.sm),
                        _buildRatingRow(product),
                        const SizedBox(height: AppSpacing.lg),
                        const Divider(color: AppColors.divider, height: 1),
                        const SizedBox(height: AppSpacing.lg),
                        _buildColorSelector(product),
                        const SizedBox(height: AppSpacing.lg),
                        const Divider(color: AppColors.divider, height: 1),
                        const SizedBox(height: AppSpacing.lg),
                        Text('Description', style: AppTextStyles.headingSmall),
                        const SizedBox(height: AppSpacing.sm),
                        Text(product.description,
                            style: AppTextStyles.bodyLarge),
                        const SizedBox(height: AppSpacing.xl),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Permanent footer with price and action button.
          _buildBottomBar(product, widget.appState),
        ],
      ),
    );
  }

  // Builds the stars and review row.
  Widget _buildRatingRow(Product product) {
    return Row(
      children: [
        ...List.generate(
            5,
            (i) => Icon(
                  i < product.rating.floor()
                      ? Icons.star_rounded
                      : Icons.star_border_rounded,
                  size: 17,
                  color: AppColors.secondary,
                )),
        const SizedBox(width: AppSpacing.sm),
        Text('${product.rating} (${product.reviewCount} reviews)',
            style: AppTextStyles.bodyMedium),
      ],
    );
  }

  // Builds interactive color selection dots.
  Widget _buildColorSelector(Product product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Text('Color', style: AppTextStyles.headingSmall),
          const SizedBox(width: 8),
          Text(_variant.colorName,
              style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.secondary, fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: List.generate(product.variants.length, (i) {
            final v = product.variants[i];
            final selected = i == _selectedVariantIndex;
            final c = Color(v.colorValue);
            return GestureDetector(
              onTap: () => _selectVariant(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: selected ? 38 : 32,
                height: selected ? 38 : 32,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: c,
                  shape: BoxShape.circle,
                  boxShadow: selected
                      ? [
                          BoxShadow(
                              color: c.withOpacity(0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 2))
                        ]
                      : null,
                ),
                child: selected
                    ? Icon(Icons.check_rounded,
                        size: 16,
                        color: c.computeLuminance() > 0.4
                            ? AppColors.primary
                            : AppColors.surface)
                    : null,
              ),
            );
          }),
        ),
      ],
    );
  }

  // Builds the fixed bottom bar.
  Widget _buildBottomBar(Product product, AppState appState) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.md),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
              color: AppColors.shadow, blurRadius: 16, offset: Offset(0, -4))
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('From', style: AppTextStyles.label),
              Text('\$${product.price.toStringAsFixed(0)}',
                  style: AppTextStyles.price.copyWith(fontSize: 22)),
            ],
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: GestureDetector(
              onTap: () {
                appState.addToCart(product);
                // Shows a temporary confirmation message at the bottom.
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(
                      '${product.name} (${_variant.colorName}) added.',
                      style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textPrimary, fontSize: 15)),
                  backgroundColor: AppColors.secondary,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md)),
                  duration: const Duration(seconds: 2),
                ));
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(AppRadius.full)),
                child: Center(
                  child: Text(
                    appState.isInCart(product.id) ? 'Add More' : 'Add to Cart',
                    style: AppTextStyles.button,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // A fallback widget displayed when an image fails to load.
  Widget _placeholder() => Container(
        color: AppColors.surfaceVariant,
        child: const Center(
          child:
              Icon(Icons.chair_outlined, size: 80, color: AppColors.textHint),
        ),
      );
}

// Reusable circular button (Favourite & Back).
class _CircleButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  const _CircleButton({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface.withOpacity(0.9),
          shape: BoxShape.circle,
          boxShadow: const [BoxShadow(color: AppColors.shadow, blurRadius: 8)],
        ),
        child: child,
      ),
    );
  }
}
