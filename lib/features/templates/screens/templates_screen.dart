import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radii.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../models/template_view.dart';
import '../providers/templates_providers.dart';
import '../providers/templates_repository_provider.dart';

class TemplatesScreen extends ConsumerWidget {
  const TemplatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templatesAsync = ref.watch(filteredTemplateViewsProvider);
    final searchQuery = ref.watch(templatesSearchQueryProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        AppTextField(
          label: 'Search templates',
          hintText: 'Search by template name, product, size, notes...',
          prefixIcon: Icons.search,
          controller: TextEditingController.fromValue(
            TextEditingValue(
              text: searchQuery,
              selection: TextSelection.collapsed(offset: searchQuery.length),
            ),
          ),
          onChanged: (value) {
            ref.read(templatesSearchQueryProvider.notifier).state = value;
          },
        ),
        const SizedBox(height: AppSpacing.md),
        templatesAsync.when(
          data: (items) {
            if (items.isEmpty) {
              return const AppCard(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: Text(
                    'No templates found. Save one first from Pricing.',
                    style: AppTextStyles.subtitle,
                  ),
                ),
              );
            }

            return Column(
              children: items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: _TemplateCard(item: item),
                    ),
                  )
                  .toList(),
            );
          },
          loading: () => const AppCard(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ),
          error: (error, stackTrace) => AppCard(
            child: Text(
              error.toString(),
              style: AppTextStyles.body.copyWith(color: AppColors.danger),
            ),
          ),
        ),
      ],
    );
  }
}

class _TemplateCard extends ConsumerWidget {
  const _TemplateCard({required this.item});

  final TemplateView item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accessoryCount =
        (jsonDecode(item.selectedAccessoryIdsJson) as List<dynamic>).length;
    final additionCount =
        (jsonDecode(item.selectedAdditionIdsJson) as List<dynamic>).length;

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      onTap: () => _showTemplateDetailsDialog(context, item),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.name, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                _MetaChip(label: item.productTypeName),
                _MetaChip(label: item.sizeName),
                _MetaChip(label: item.threadTypeName),
                _MetaChip(label: 'Threads: ${item.threadCount}'),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (item.notes.trim().isNotEmpty)
              Text(
                item.notes,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.subtitle,
              ),
            if (item.notes.trim().isNotEmpty)
              const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Extras: $accessoryCount accessories • $additionCount additions',
                    style: AppTextStyles.caption,
                  ),
                ),
                Text(
                  '\$${item.finalCost.toStringAsFixed(0)}',
                  style: AppTextStyles.headline.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                        AppRouter.pricing,
                        arguments: item.id,
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      backgroundColor: AppColors.surfaceAlt,
                    ),
                    child: const Text('Use in Pricing'),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: () async {
                      try {
                        await ref
                            .read(templatesRepositoryProvider)
                            .createOrderFromTemplate(templateId: item.id);

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Order created from template'),
                            ),
                          );
                        }
                      } catch (_) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Could not create order'),
                              backgroundColor: AppColors.danger,
                            ),
                          );
                        }
                      }
                    },
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: const Text('Create Order'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceAlt,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(label, style: AppTextStyles.label),
    );
  }
}

Future<void> _showTemplateDetailsDialog(
  BuildContext context,
  TemplateView item,
) async {
  final accessoryIds =
      (jsonDecode(item.selectedAccessoryIdsJson) as List<dynamic>).length;
  final additionIds =
      (jsonDecode(item.selectedAdditionIdsJson) as List<dynamic>).length;

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(item.name),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailRow(label: 'Product Type', value: item.productTypeName),
              _DetailRow(label: 'Size', value: item.sizeName),
              _DetailRow(label: 'Thread Type', value: item.threadTypeName),
              _DetailRow(label: 'Thread Count', value: '${item.threadCount}'),
              _DetailRow(
                label: 'Manual Adjustment',
                value: '\$${item.manualAdjustment.toStringAsFixed(0)}',
              ),
              _DetailRow(
                label: 'Accessories',
                value: '$accessoryIds selected',
              ),
              _DetailRow(
                label: 'Additions',
                value: '$additionIds selected',
              ),
              _DetailRow(
                label: 'Final Cost',
                value: '\$${item.finalCost.toStringAsFixed(0)}',
                isStrong: true,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text('Notes', style: AppTextStyles.label),
              const SizedBox(height: AppSpacing.xs),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  item.notes.trim().isEmpty ? 'No notes' : item.notes,
                  style: AppTextStyles.body,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      );
    },
  );
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.isStrong = false,
  });

  final String label;
  final String value;
  final bool isStrong;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: AppTextStyles.subtitle),
          ),
          Text(
            value,
            style: isStrong
                ? AppTextStyles.title.copyWith(color: AppColors.primary)
                : AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}