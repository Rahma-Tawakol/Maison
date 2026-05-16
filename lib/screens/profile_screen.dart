import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- HEADER ---
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  0,
                ),
                child: Text('Profile', style: AppTextStyles.displayLarge),
              ),

              const SizedBox(height: AppSpacing.lg),

              // --- USER PROFILE CARD ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Row(
                    children: [
                      // User Avatar.
                      Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(
                          color: AppColors.secondary,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            'R',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: AppColors.surface,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'User name',
                            style: AppTextStyles.headingMedium.copyWith(
                              color: AppColors.surface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'user@example.com',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textHint,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // --- STATISTICS ROW ---
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Row(
                  children: [
                    _StatCard(label: 'Orders', value: '12'),
                    SizedBox(width: AppSpacing.md),
                    _StatCard(label: 'Wishlist', value: '3'),
                    SizedBox(width: AppSpacing.md),
                    _StatCard(label: 'Reviews', value: '5'),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // --- MENU SECTIONS ---
              const _SectionTitle('Account'),
              const _MenuItem(
                  icon: Icons.person_outline_rounded, label: 'Edit Profile'),
              const _MenuItem(
                  icon: Icons.location_on_outlined, label: 'Saved Addresses'),
              const _MenuItem(
                  icon: Icons.credit_card_outlined, label: 'Payment Methods'),

              const SizedBox(height: AppSpacing.lg),

              const _SectionTitle('Orders'),
              const _MenuItem(
                  icon: Icons.receipt_long_outlined, label: 'Order History'),
              const _MenuItem(
                  icon: Icons.local_shipping_outlined, label: 'Track Order'),
              const _MenuItem(
                  icon: Icons.assignment_return_outlined,
                  label: 'Returns & Refunds'),

              const SizedBox(height: AppSpacing.lg),

              const _SectionTitle('Support'),
              const _MenuItem(
                  icon: Icons.help_outline_rounded, label: 'Help Centre'),
              const _MenuItem(
                  icon: Icons.chat_bubble_outline_rounded, label: 'Contact Us'),
              const _MenuItem(
                  icon: Icons.star_outline_rounded, label: 'Rate the App'),

              const SizedBox(height: AppSpacing.lg),

              // Sign out action button.
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: GestureDetector(
                  onTap: () {
                    // Logic for signing out.
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: AppSpacing.md),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(AppRadius.full),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: const Center(
                      child: Text('Sign Out', style: AppTextStyles.button),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget for displaying key metrics.
class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.accent.withOpacity(0.3),
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(value, style: AppTextStyles.headingMedium),
            const SizedBox(height: 2),
            Text(label,
                style: AppTextStyles.label.copyWith(color: AppColors.primary)),
          ],
        ),
      ),
    );
  }
}

// Section header used in the profile list.
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.label.copyWith(letterSpacing: 1.5),
      ),
    );
  }
}

// List item.
class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MenuItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.accent, size: 22),
        title: Text(label, style: AppTextStyles.bodyLarge),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 14,
          color: AppColors.textHint,
        ),
        onTap: () {
          // Navigate to respective sub-page.
        },
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
      ),
    );
  }
}
