import 'package:flutter/material.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_primary_button.dart';

class DashboardHomeScreen extends StatelessWidget {
  const DashboardHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        const Text(
          'Manage your pricing, orders, templates, and materials from one place.',
          style: AppTextStyles.subtitle,
        ),
        const SizedBox(height: AppSpacing.lg),
        const Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Total Orders',
                value: '0',
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: _StatCard(
                label: 'Pending',
                value: '\$0',
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        const _StatCard(
          label: 'Low Stock Items',
          value: '0',
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Quick Start', style: AppTextStyles.title),
              const SizedBox(height: AppSpacing.sm),
              const Text(
                'Start with Pricing Setup. This is where product types, sizes, thread types, accessories, additions, and base prices are defined.',
                style: AppTextStyles.subtitle,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppPrimaryButton(
                label: 'Open Pricing Setup',
                icon: Icons.settings_suggest_outlined,
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRouter.pricingSetup);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: AppTextStyles.headline.copyWith(
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(label, style: AppTextStyles.subtitle),
        ],
      ),
    );
  }
}