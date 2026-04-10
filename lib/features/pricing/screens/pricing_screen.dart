import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_radii.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/theme_extensions.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../pricing_setup/providers/pricing_setup_providers.dart';
import '../providers/pricing_controller.dart';
import '../providers/pricing_repository_provider.dart';

class PricingScreen extends ConsumerStatefulWidget {
  const PricingScreen({
    super.key,
    this.initialTemplateId,
  });

  final String? initialTemplateId;

  @override
  ConsumerState<PricingScreen> createState() => _PricingScreenState();
}

class _PricingScreenState extends ConsumerState<PricingScreen> {
  bool _didLoadInitialTemplate = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final productTypesAsync = ref.watch(pricingSetupProductTypesProvider);
    final sizesAsync = ref.watch(pricingSetupSizesProvider);
    final threadTypesAsync = ref.watch(pricingSetupThreadTypesProvider);
    final accessoriesAsync = ref.watch(pricingSetupAccessoriesProvider);
    final additionsAsync = ref.watch(pricingSetupAdditionsProvider);

    final formState = ref.watch(pricingControllerProvider);
    final controller = ref.read(pricingControllerProvider.notifier);

    final productTypes = productTypesAsync.asData?.value ?? const [];
    final sizes = sizesAsync.asData?.value ?? const [];
    final threadTypes = threadTypesAsync.asData?.value ?? const [];
    final accessories = accessoriesAsync.asData?.value ?? const [];
    final additions = additionsAsync.asData?.value ?? const [];

    if (!_didLoadInitialTemplate && widget.initialTemplateId != null) {
      _didLoadInitialTemplate = true;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final repository = ref.read(pricingRepositoryProvider);
        final template =
            await repository.getTemplateById(widget.initialTemplateId!);

        if (!mounted || template == null) return;

        ref.read(pricingControllerProvider.notifier).applyTemplate(
              templateId: widget.initialTemplateId!,
              template: template,
            );
      });
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.ensureSelections(
        productTypeIds: productTypes.map((e) => e.id).toList(),
        sizeIds: sizes.map((e) => e.id).toList(),
        threadTypeIds: threadTypes.map((e) => e.id).toList(),
      );

      final availableAccessoryIds = accessories
          .where(
            (item) =>
                item.productTypeId == null ||
                item.productTypeId == formState.selectedProductTypeId,
          )
          .map((e) => e.id)
          .toSet();

      final availableAdditionIds = additions
          .where(
            (item) =>
                item.productTypeId == null ||
                item.productTypeId == formState.selectedProductTypeId,
          )
          .map((e) => e.id)
          .toSet();

      controller.syncSelectedExtras(
        validAccessoryIds: availableAccessoryIds,
        validAdditionIds: availableAdditionIds,
      );
    });

    final selectedBaseCostAsync = ref.watch(selectedBaseCostProvider);

    final availableAccessories = accessories
        .where(
          (item) =>
              item.productTypeId == null ||
              item.productTypeId == formState.selectedProductTypeId,
        )
        .toList();

    final availableAdditions = additions
        .where(
          (item) =>
              item.productTypeId == null ||
              item.productTypeId == formState.selectedProductTypeId,
        )
        .toList();

    final accessoryTotal = availableAccessories
        .where((item) => formState.selectedAccessoryIds.contains(item.id))
        .fold<double>(0, (sum, item) => sum + item.price);

    final additionTotal = availableAdditions
        .where((item) => formState.selectedAdditionIds.contains(item.id))
        .fold<double>(0, (sum, item) => sum + item.price);

    final manualAdjustment =
        double.tryParse(formState.manualAdjustment.trim()) ?? 0;

    final baseCost = selectedBaseCostAsync.asData?.value ?? 0;
    final computedTotal =
        (baseCost * formState.threadCount) +
            accessoryTotal +
            additionTotal +
            manualAdjustment;

    final finalCost = double.tryParse(formState.finalCostOverride.trim()) ??
        computedTotal;

    final selectedProductTypeName = _findNameById(
      items: productTypes,
      selectedId: formState.selectedProductTypeId,
    );
    final selectedSizeName = _findNameById(
      items: sizes,
      selectedId: formState.selectedSizeId,
    );
    final selectedThreadTypeName = _findNameById(
      items: threadTypes,
      selectedId: formState.selectedThreadTypeId,
    );

    final hasCompleteSelection =
        formState.selectedProductTypeId != null &&
        formState.selectedSizeId != null &&
        formState.selectedThreadTypeId != null;

    final hasBasePrice = selectedBaseCostAsync.asData?.value != null;
    final canSubmit =
        hasCompleteSelection &&
        hasBasePrice &&
        !formState.isSubmitting;

    return Material(
      color: context.appBackground,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                _SectionCard(
                  number: '01',
                  title: l10n.pricingBasicSelectionTitle,
                  subtitle: l10n.pricingBasicSelectionSubtitle,
                  child: Column(
                    children: [
                      _SelectionDropdown(
                        label: l10n.productTypeLabel,
                        value: formState.selectedProductTypeId,
                        items: productTypes
                            .map(
                              (item) => DropdownMenuItem<String>(
                                value: item.id,
                                child: Text(item.name),
                              ),
                            )
                            .toList(),
                        onChanged: controller.selectProductType,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _SelectionDropdown(
                        label: l10n.sizeLabel,
                        value: formState.selectedSizeId,
                        items: sizes
                            .map(
                              (item) => DropdownMenuItem<String>(
                                value: item.id,
                                child: Text(item.name),
                              ),
                            )
                            .toList(),
                        onChanged: controller.selectSize,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _SelectionDropdown(
                        label: l10n.threadTypeLabel,
                        value: formState.selectedThreadTypeId,
                        items: threadTypes
                            .map(
                              (item) => DropdownMenuItem<String>(
                                value: item.id,
                                child: Text(item.name),
                              ),
                            )
                            .toList(),
                        onChanged: controller.selectThreadType,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _BaseCostCard(
                        state: selectedBaseCostAsync,
                        threadCount: formState.threadCount,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _SectionCard(
                  number: '02',
                  title: l10n.threadCountLabel,
                  subtitle: l10n.pricingThreadCountSubtitle,
                  child: _ThreadCountSelector(
                    count: formState.threadCount,
                    onDecrement: controller.decrementThreadCount,
                    onIncrement: controller.incrementThreadCount,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _SectionCard(
                  number: '03',
                  title: l10n.accessoriesLabel,
                  subtitle: l10n.pricingAccessoriesSubtitle,
                  child: availableAccessories.isEmpty
                      ? _InlineEmptyState(
                          message: l10n.noAccessoriesAvailable,
                        )
                      : Wrap(
                          spacing: AppSpacing.xs,
                          runSpacing: AppSpacing.xs,
                          children: availableAccessories
                              .map(
                                (item) => FilterChip(
                                  label: Text(
                                    '${item.name} (+\$${item.price.toStringAsFixed(0)})',
                                  ),
                                  selected: formState.selectedAccessoryIds
                                      .contains(item.id),
                                  onSelected: (_) =>
                                      controller.toggleAccessory(item.id),
                                  selectedColor: context.appPrimarySoft,
                                  checkmarkColor: context.appPrimary,
                                  side: BorderSide(color: context.appBorder),
                                  backgroundColor: context.appSurfaceAlt,
                                  labelStyle: AppTextStyles.label.copyWith(
                                    color: context.appTextPrimary,
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                ),
                const SizedBox(height: AppSpacing.md),
                _SectionCard(
                  number: '04',
                  title: l10n.additionsLabel,
                  subtitle: l10n.pricingAdditionsSubtitle,
                  child: availableAdditions.isEmpty
                      ? _InlineEmptyState(
                          message: l10n.noAdditionsAvailable,
                        )
                      : Wrap(
                          spacing: AppSpacing.xs,
                          runSpacing: AppSpacing.xs,
                          children: availableAdditions
                              .map(
                                (item) => FilterChip(
                                  label: Text(
                                    '${item.name} (+\$${item.price.toStringAsFixed(0)})',
                                  ),
                                  selected: formState.selectedAdditionIds
                                      .contains(item.id),
                                  onSelected: (_) =>
                                      controller.toggleAddition(item.id),
                                  selectedColor: context.appPrimarySoft,
                                  checkmarkColor: context.appPrimary,
                                  side: BorderSide(color: context.appBorder),
                                  backgroundColor: context.appSurfaceAlt,
                                  labelStyle: AppTextStyles.label.copyWith(
                                    color: context.appTextPrimary,
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                ),
                const SizedBox(height: AppSpacing.md),
                _SectionCard(
                  number: '05',
                  title: l10n.manualAdjustmentLabel,
                  subtitle: l10n.pricingManualAdjustmentSubtitle,
                  child: AppTextField(
                    label: l10n.manualAdjustmentLabel,
                    hintText: l10n.manualAdjustmentHint,
                    prefixIcon: Icons.tune,
                    controller: TextEditingController.fromValue(
                      TextEditingValue(
                        text: formState.manualAdjustment,
                        selection: TextSelection.collapsed(
                          offset: formState.manualAdjustment.length,
                        ),
                      ),
                    ),
                    onChanged: controller.setManualAdjustment,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _SectionCard(
                  number: '06',
                  title: l10n.notesLabel,
                  subtitle: l10n.pricingNotesSubtitle,
                  child: AppTextField(
                    label: l10n.notesLabel,
                    hintText: l10n.pricingNotesHint,
                    maxLines: 4,
                    controller: TextEditingController.fromValue(
                      TextEditingValue(
                        text: formState.notes,
                        selection: TextSelection.collapsed(
                          offset: formState.notes.length,
                        ),
                      ),
                    ),
                    onChanged: controller.setNotes,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _SectionCard(
                  number: '07',
                  title: l10n.finalCostOverrideLabel,
                  subtitle: l10n.pricingFinalCostOverrideSubtitle,
                  child: AppTextField(
                    label: l10n.finalCostLabel,
                    hintText: l10n.finalCostOverrideHint,
                    prefixIcon: Icons.attach_money,
                    controller: TextEditingController.fromValue(
                      TextEditingValue(
                        text: formState.finalCostOverride,
                        selection: TextSelection.collapsed(
                          offset: formState.finalCostOverride.length,
                        ),
                      ),
                    ),
                    onChanged: controller.setFinalCostOverride,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _SectionCard(
                  number: '08',
                  title: l10n.pricingSummaryTitle,
                  subtitle: l10n.pricingSummarySubtitle,
                  child: _SummaryCard(
                    productTypeName: selectedProductTypeName,
                    sizeName: selectedSizeName,
                    threadTypeName: selectedThreadTypeName,
                    baseCost: baseCost,
                    threadCount: formState.threadCount,
                    accessoryTotal: accessoryTotal,
                    additionTotal: additionTotal,
                    manualAdjustment: manualAdjustment,
                    computedTotal: computedTotal,
                    finalCost: finalCost,
                    hasBasePrice: hasBasePrice,
                  ),
                ),
                if (!hasBasePrice && hasCompleteSelection)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.md),
                    child: AppCard(
                      child: Text(
                        l10n.noBasePriceFound,
                        style: AppTextStyles.body.copyWith(
                          color: context.appTextPrimary,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          _StickyPricingActionBar(
            finalCost: finalCost,
            isSubmitting: formState.isSubmitting,
            canSubmit: canSubmit,
            onSaveTemplate: () async {
              if (!canSubmit) {
                _showErrorSnackBar(
                  context,
                  l10n.completePricingFieldsMessage,
                );
                return;
              }

              final templateName = await _showTemplateNameDialog(context);
              if (templateName == null || templateName.trim().isEmpty) return;

              final repository = ref.read(pricingRepositoryProvider);
              controller.setSubmitting(true);

              try {
                await repository.saveTemplateFromPricing(
                  name: templateName.trim(),
                  productTypeId: formState.selectedProductTypeId!,
                  sizeId: formState.selectedSizeId!,
                  threadTypeId: formState.selectedThreadTypeId!,
                  threadCount: formState.threadCount,
                  selectedAccessoryIds: formState.selectedAccessoryIds.toList(),
                  selectedAdditionIds: formState.selectedAdditionIds.toList(),
                  manualAdjustment: manualAdjustment,
                  notes: formState.notes.trim(),
                  finalCost: finalCost,
                );

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.templateSavedSuccess),
                    ),
                  );
                }
              } catch (_) {
                if (context.mounted) {
                  _showErrorSnackBar(context, l10n.templateSaveError);
                }
              } finally {
                controller.setSubmitting(false);
              }
            },
            onCreateOrder: () async {
              if (!canSubmit) {
                _showErrorSnackBar(
                  context,
                  l10n.completePricingFieldsMessage,
                );
                return;
              }

              final description =
                  '$selectedProductTypeName - $selectedSizeName - $selectedThreadTypeName';

              final repository = ref.read(pricingRepositoryProvider);
              controller.setSubmitting(true);

              try {
                await repository.createOrderFromPricing(
                  description: description,
                  notes: formState.notes.trim(),
                  productTypeId: formState.selectedProductTypeId!,
                  sizeId: formState.selectedSizeId!,
                  threadTypeId: formState.selectedThreadTypeId!,
                  threadCount: formState.threadCount,
                  selectedAccessoryIds: formState.selectedAccessoryIds.toList(),
                  selectedAdditionIds: formState.selectedAdditionIds.toList(),
                  manualAdjustment: manualAdjustment,
                  baseCost: baseCost,
                  finalCost: finalCost,
                );

                controller.resetAfterSuccess();

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.orderCreatedSuccess),
                    ),
                  );
                }
              } catch (_) {
                if (context.mounted) {
                  _showErrorSnackBar(context, l10n.orderCreateError);
                }
              } finally {
                controller.setSubmitting(false);
              }
            },
          ),
        ],
      ),
    );
  }
}

String _findNameById({
  required List<dynamic> items,
  required String? selectedId,
}) {
  if (selectedId == null) return '—';
  for (final item in items) {
    if (item.id == selectedId) {
      return item.name as String;
    }
  }
  return '—';
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String number;
  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: context.appPrimarySoft,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  border: Border.all(color: context.appBorder),
                ),
                alignment: Alignment.center,
                child: Text(
                  number,
                  style: AppTextStyles.label.copyWith(
                    color: context.appPrimary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.title.copyWith(
                        color: context.appTextPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      subtitle,
                      style: AppTextStyles.subtitle.copyWith(
                        color: context.appTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}

class _SelectionDropdown extends StatelessWidget {
  const _SelectionDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: items.any((item) => item.value == value) ? value : null,
      dropdownColor: context.appSurfaceAlt,
      decoration: InputDecoration(labelText: label),
      items: items,
      onChanged: onChanged,
    );
  }
}

class _BaseCostCard extends StatelessWidget {
  const _BaseCostCard({
    required this.state,
    required this.threadCount,
  });

  final AsyncValue<double?> state;
  final int threadCount;

  @override
  Widget build(BuildContext context) {
    return state.when(
      data: (baseCost) {
        if (baseCost == null) {
          return _InlineEmptyState(
            message: AppLocalizations.of(context)!.chooseCombinationMessage,
          );
        }

        return Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.appSurfaceAlt,
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(color: context.appBorder),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.baseCostTimesCount,
                  style: AppTextStyles.subtitle.copyWith(
                    color: context.appTextSecondary,
                  ),
                ),
              ),
              Text(
                '\$${baseCost.toStringAsFixed(0)} × $threadCount',
                style: AppTextStyles.title.copyWith(
                  color: context.appPrimary,
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (_, __) => _InlineEmptyState(
        message: AppLocalizations.of(context)!.baseCostLoadError,
      ),
    );
  }
}

class _ThreadCountSelector extends StatelessWidget {
  const _ThreadCountSelector({
    required this.count,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int count;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _CountButton(
          icon: Icons.remove,
          onPressed: onDecrement,
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Container(
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.appSurfaceAlt,
              borderRadius: BorderRadius.circular(AppRadii.md),
              border: Border.all(color: context.appBorder),
            ),
            child: Text(
              '$count',
              style: AppTextStyles.headline.copyWith(
                color: context.appPrimary,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        _CountButton(
          icon: Icons.add,
          onPressed: onIncrement,
        ),
      ],
    );
  }
}

class _CountButton extends StatelessWidget {
  const _CountButton({
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 52,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: context.appBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          backgroundColor: context.appSurfaceAlt,
        ),
        child: Icon(icon, color: context.appTextPrimary),
      ),
    );
  }
}

class _InlineEmptyState extends StatelessWidget {
  const _InlineEmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.appSurfaceAlt,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: context.appBorder),
      ),
      child: Text(
        message,
        style: AppTextStyles.subtitle.copyWith(
          color: context.appTextSecondary,
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.productTypeName,
    required this.sizeName,
    required this.threadTypeName,
    required this.baseCost,
    required this.threadCount,
    required this.accessoryTotal,
    required this.additionTotal,
    required this.manualAdjustment,
    required this.computedTotal,
    required this.finalCost,
    required this.hasBasePrice,
  });

  final String productTypeName;
  final String sizeName;
  final String threadTypeName;
  final double baseCost;
  final int threadCount;
  final double accessoryTotal;
  final double additionTotal;
  final double manualAdjustment;
  final double computedTotal;
  final double finalCost;
  final bool hasBasePrice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        _SummaryRow(label: l10n.productTypeLabel, value: productTypeName),
        _SummaryRow(label: l10n.sizeLabel, value: sizeName),
        _SummaryRow(label: l10n.threadTypeLabel, value: threadTypeName),
        _SummaryRow(
          label: l10n.baseCostLabel,
          value: hasBasePrice ? '\$${baseCost.toStringAsFixed(0)}' : '—',
        ),
        _SummaryRow(
          label: l10n.baseCostTimesCount,
          value: hasBasePrice
              ? '\$${(baseCost * threadCount).toStringAsFixed(0)}'
              : '—',
        ),
        _SummaryRow(
          label: l10n.accessoriesLabel,
          value: '\$${accessoryTotal.toStringAsFixed(0)}',
        ),
        _SummaryRow(
          label: l10n.additionsLabel,
          value: '\$${additionTotal.toStringAsFixed(0)}',
        ),
        _SummaryRow(
          label: l10n.manualAdjustmentLabel,
          value: '\$${manualAdjustment.toStringAsFixed(0)}',
        ),
        _SummaryRow(
          label: l10n.computedTotalLabel,
          value: '\$${computedTotal.toStringAsFixed(0)}',
        ),
        const Divider(height: AppSpacing.xl),
        _SummaryRow(
          label: l10n.finalCostLabel,
          value: '\$${finalCost.toStringAsFixed(0)}',
          isStrong: true,
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isStrong = false,
  });

  final String label;
  final String value;
  final bool isStrong;

  @override
  Widget build(BuildContext context) {
    final textStyle = isStrong
        ? AppTextStyles.title.copyWith(color: context.appPrimary)
        : AppTextStyles.body.copyWith(color: context.appTextPrimary);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.subtitle.copyWith(
                color: context.appTextSecondary,
              ),
            ),
          ),
          Text(value, style: textStyle),
        ],
      ),
    );
  }
}

class _StickyPricingActionBar extends StatelessWidget {
  const _StickyPricingActionBar({
    required this.finalCost,
    required this.isSubmitting,
    required this.canSubmit,
    required this.onSaveTemplate,
    required this.onCreateOrder,
  });

  final double finalCost;
  final bool isSubmitting;
  final bool canSubmit;
  final VoidCallback onSaveTemplate;
  final VoidCallback onCreateOrder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Material(
      color: context.appSurface,
      child: Container(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          MediaQuery.of(context).padding.bottom > 0
              ? MediaQuery.of(context).padding.bottom
              : AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: context.appSurface,
          border: Border(
            top: BorderSide(color: context.appBorder),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  l10n.finalCostLabel,
                  style: AppTextStyles.subtitle.copyWith(
                    color: context.appTextSecondary,
                  ),
                ),
                const Spacer(),
                Text(
                  '\$${finalCost.toStringAsFixed(0)}',
                  style: AppTextStyles.headline.copyWith(
                    color: context.appPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: canSubmit && !isSubmitting ? onSaveTemplate : null,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      side: BorderSide(color: context.appBorder),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      backgroundColor: context.appSurfaceAlt,
                    ),
                    child: Text(l10n.saveTemplateButton),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppPrimaryButton(
                    label: isSubmitting
                        ? l10n.savingButton
                        : l10n.createOrderButton,
                    onPressed:
                        canSubmit && !isSubmitting ? onCreateOrder : null,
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

Future<String?> _showTemplateNameDialog(BuildContext context) async {
  final controller = TextEditingController();
  final l10n = AppLocalizations.of(context)!;

  return showDialog<String>(
    context: context,
    builder: (dialogContext) {
      bool isSaving = false;

      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF1D1917)
                : Colors.white,
            title: Text(l10n.saveTemplateDialogTitle),
            content: AppTextField(
              controller: controller,
              label: l10n.templateNameLabel,
              hintText: l10n.templateNameHint,
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogContext),
                child: Text(l10n.cancelButton),
              ),
              FilledButton(
                onPressed: isSaving
                    ? null
                    : () {
                        final value = controller.text.trim();
                        if (value.isEmpty) return;
                        setState(() => isSaving = true);
                        Navigator.pop(dialogContext, value);
                      },
                child: Text(isSaving ? l10n.savingButton : l10n.saveButton),
              ),
            ],
          );
        },
      );
    },
  );
}

void _showErrorSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: context.appDanger,
      content: Text(message),
    ),
  );
}