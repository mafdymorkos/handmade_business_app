import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/features/materials/providers/material_providers.dart';
import 'package:handmade_business_app/features/materials/providers/material_repository_provider.dart';
import 'package:handmade_business_app/features/materials/providers/materials_sync_providers.dart';
import 'package:intl/intl.dart';

import '../../../app/theme/app_radii.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/theme_extensions.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../models/material_view.dart';

class MaterialsScreen extends ConsumerWidget {
  const MaterialsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final materialsAsync = ref.watch(filteredMaterialsProvider);
    final summaryAsync = ref.watch(shortagesSummaryProvider);
    final query = ref.watch(materialsSearchQueryProvider);
    final filter = ref.watch(materialsFilterProvider);

    return Material(
      color: context.appBackground,
      child: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              AppTextField(
                label: l10n.searchMaterialsLabel,
                hintText: l10n.searchMaterialsHint,
                prefixIcon: Icons.search,
                controller: TextEditingController.fromValue(
                  TextEditingValue(
                    text: query,
                    selection: TextSelection.collapsed(offset: query.length),
                  ),
                ),
                onChanged: (value) {
                  ref.read(materialsSearchQueryProvider.notifier).state = value;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              summaryAsync.when(
                data: (summary) => Row(
                  children: [
                    Expanded(
                      child: _SummaryCard(
                        label: l10n.lowStockLabel,
                        value: '${summary.lowStockCount}',
                        color: context.appWarning,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: _SummaryCard(
                        label: l10n.outOfStockLabel,
                        value: '${summary.outOfStockCount}',
                        color: context.appDanger,
                      ),
                    ),
                  ],
                ),
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                child: Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    _FilterChipButton(
                      label: l10n.filterAll,
                      selected: filter == 'all',
                      onTap: () {
                        ref.read(materialsFilterProvider.notifier).state =
                            'all';
                      },
                    ),
                    _FilterChipButton(
                      label: l10n.lowStockLabel,
                      selected: filter == 'low_stock',
                      onTap: () {
                        ref.read(materialsFilterProvider.notifier).state =
                            'low_stock';
                      },
                    ),
                    _FilterChipButton(
                      label: l10n.outOfStockLabel,
                      selected: filter == 'out_of_stock',
                      onTap: () {
                        ref.read(materialsFilterProvider.notifier).state =
                            'out_of_stock';
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              materialsAsync.when(
                data: (items) {
                  if (items.isEmpty) {
                    return AppCard(
                      child: Padding(
                        padding:
                            const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                        child: Text(
                          l10n.noMaterialsFound,
                          style: AppTextStyles.subtitle.copyWith(
                            color: context.appTextSecondary,
                          ),
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: items
                        .map(
                          (item) => Padding(
                            padding:
                                const EdgeInsets.only(bottom: AppSpacing.md),
                            child: _MaterialCard(item: item),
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
                error: (error, _) => AppCard(
                  child: Text(
                    error.toString(),
                    style: AppTextStyles.body.copyWith(
                      color: context.appDanger,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 96),
            ],
          ),
          PositionedDirectional(
            end: AppSpacing.md,
            bottom: AppSpacing.md,
            child: FloatingActionButton.extended(
              backgroundColor: context.appPrimary,
              foregroundColor: Colors.white,
              onPressed: () => _showMaterialEditorDialog(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.addMaterialButton),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AppCard(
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
          Text(
            value,
            style: AppTextStyles.headline.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: context.appPrimarySoft,
      checkmarkColor: context.appPrimary,
      side: BorderSide(color: context.appBorder),
      backgroundColor: context.appSurfaceAlt,
      labelStyle: AppTextStyles.label.copyWith(
        color: context.appTextPrimary,
      ),
    );
  }
}

class _MaterialCard extends ConsumerWidget {
  const _MaterialCard({required this.item});

  final MaterialView item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final formatter =
        DateFormat.yMd(Localizations.localeOf(context).languageCode).add_jm();

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      onTap: () => _showMaterialEditorDialog(
        context,
        ref,
        editingItem: item,
      ),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.name,
              style: AppTextStyles.title.copyWith(
                color: context.appTextPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                _MetaChip(label: item.type),
                _MetaChip(label: item.unit),
                if (item.color != null && item.color!.trim().isNotEmpty)
                  _MetaChip(label: item.color!),
                if (item.isOutOfStock)
                  _StatusChip(
                    label: l10n.outOfStockLabel,
                    color: context.appDanger,
                  )
                else if (item.isLowStock)
                  _StatusChip(
                    label: l10n.lowStockLabel,
                    color: context.appWarning,
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: _ValueBlock(
                    label: l10n.currentStockLabel,
                    value: '${item.stock.toStringAsFixed(0)} ${item.unit}',
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _ValueBlock(
                    label: l10n.minStockLabel,
                    value: '${item.minStock.toStringAsFixed(0)} ${item.unit}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (item.isLowStock)
              Text(
                '${l10n.shortageAmountLabel}: ${item.shortageAmount.toStringAsFixed(0)} ${item.unit}',
                style: AppTextStyles.body.copyWith(
                  color: context.appWarning,
                ),
              ),
            if (item.isLowStock) const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${l10n.updatedAtLabel}: ${formatter.format(item.updatedAt)}',
                    style: AppTextStyles.caption.copyWith(
                      color: context.appTextSecondary,
                    ),
                  ),
                ),
                _QuickStockButton(
                  label: '+',
                  onPressed: () => _showStockAdjustDialog(
                    context,
                    ref,
                    item: item,
                    mode: _StockAdjustMode.add,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                _QuickStockButton(
                  label: '-',
                  onPressed: () => _showStockAdjustDialog(
                    context,
                    ref,
                    item: item,
                    mode: _StockAdjustMode.remove,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                _QuickStockButton(
                  label: l10n.setStockShort,
                  onPressed: () => _showStockAdjustDialog(
                    context,
                    ref,
                    item: item,
                    mode: _StockAdjustMode.setExact,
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

class _ValueBlock extends StatelessWidget {
  const _ValueBlock({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.appSurfaceAlt,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: context.appBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.subtitle.copyWith(
              color: context.appTextSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: AppTextStyles.title.copyWith(
              color: context.appTextPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickStockButton extends StatelessWidget {
  const _QuickStockButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(42, 40),
        side: BorderSide(color: context.appBorder),
        backgroundColor: context.appSurfaceAlt,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
        ),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      ),
      child: Text(label),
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
        color: context.appSurfaceAlt,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: context.appBorder),
      ),
      child: Text(
        label,
        style: AppTextStyles.label.copyWith(
          color: context.appTextPrimary,
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: color.withOpacity(0.45)),
      ),
      child: Text(
        label,
        style: AppTextStyles.label.copyWith(color: color),
      ),
    );
  }
}

enum _StockAdjustMode { add, remove, setExact }

Future<void> _showStockAdjustDialog(
  BuildContext context,
  WidgetRef ref, {
  required MaterialView item,
  required _StockAdjustMode mode,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final controller = TextEditingController();

  final title = switch (mode) {
    _StockAdjustMode.add => l10n.addStockTitle,
    _StockAdjustMode.remove => l10n.removeStockTitle,
    _StockAdjustMode.setExact => l10n.setStockTitle,
  };

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      bool isSaving = false;

      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: context.appSurface,
            title: Text(title),
            content: AppTextField(
              controller: controller,
              label: l10n.quantityLabel,
              hintText: '0',
              prefixIcon: Icons.numbers,
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogContext),
                child: Text(l10n.cancelButton),
              ),
              FilledButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        final amount = double.tryParse(controller.text.trim());
                        if (amount == null || amount < 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: context.appDanger,
                              content: Text(l10n.invalidQuantityMessage),
                            ),
                          );
                          return;
                        }

                        try {
                          setState(() => isSaving = true);

                          final repo = ref.read(materialsRepositoryProvider);

                          switch (mode) {
                            case _StockAdjustMode.add:
                              await repo.increaseMaterialStock(
                                id: item.id,
                                amount: amount,
                              );
                              break;
                            case _StockAdjustMode.remove:
                              await repo.decreaseMaterialStock(
                                id: item.id,
                                amount: amount,
                              );
                              break;
                            case _StockAdjustMode.setExact:
                              await repo.setMaterialStock(
                                id: item.id,
                                stock: amount,
                              );
                              break;
                          }

                          await ref
                              .read(materialsSyncServiceProvider)
                              .syncNow();

                          if (dialogContext.mounted) {
                            Navigator.pop(dialogContext);
                          }
                        } catch (_) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: context.appDanger,
                                content: Text(l10n.materialSaveError),
                              ),
                            );
                          }
                        } finally {
                          if (context.mounted) {
                            setState(() => isSaving = false);
                          }
                        }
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

Future<void> _showMaterialEditorDialog(
  BuildContext context,
  WidgetRef ref, {
  MaterialView? editingItem,
}) async {
  final l10n = AppLocalizations.of(context)!;

  final nameController = TextEditingController(text: editingItem?.name ?? '');
  final typeController = TextEditingController(text: editingItem?.type ?? '');
  final colorController = TextEditingController(text: editingItem?.color ?? '');
  final unitController = TextEditingController(text: editingItem?.unit ?? '');
  final stockController = TextEditingController(
    text: editingItem == null ? '' : editingItem.stock.toStringAsFixed(0),
  );
  final minStockController = TextEditingController(
    text: editingItem == null ? '' : editingItem.minStock.toStringAsFixed(0),
  );

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      bool isSaving = false;
      bool isDeleting = false;

      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: context.appSurface,
            title: Text(
              editingItem == null
                  ? l10n.addMaterialButton
                  : l10n.editMaterialTitle,
            ),
            content: SizedBox(
              width: 560,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppTextField(
                      controller: nameController,
                      label: l10n.materialNameLabel,
                      hintText: l10n.materialNameHint,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      controller: typeController,
                      label: l10n.materialTypeLabel,
                      hintText: l10n.materialTypeHint,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      controller: colorController,
                      label: l10n.colorLabel,
                      hintText: l10n.colorHint,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      controller: unitController,
                      label: l10n.unitLabel,
                      hintText: l10n.unitHint,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      controller: stockController,
                      label: l10n.currentStockLabel,
                      hintText: '0',
                      prefixIcon: Icons.inventory_2_outlined,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      controller: minStockController,
                      label: l10n.minStockLabel,
                      hintText: '0',
                      prefixIcon: Icons.warning_amber_outlined,
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              if (editingItem != null)
                TextButton.icon(
                  onPressed: isDeleting
                      ? null
                      : () async {
                          final confirmed = await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: Text(l10n.deleteMaterialTitle),
                                  content: Text(l10n.deleteMaterialMessage),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(ctx, false),
                                      child: Text(l10n.cancelButton),
                                    ),
                                    FilledButton(
                                      onPressed: () => Navigator.pop(ctx, true),
                                      style: FilledButton.styleFrom(
                                        backgroundColor: context.appDanger,
                                      ),
                                      child: Text(l10n.deleteButton),
                                    ),
                                  ],
                                ),
                              ) ??
                              false;

                          if (!confirmed) return;

                          try {
                            setState(() => isDeleting = true);
                            await ref
                                .read(materialsSyncServiceProvider)
                                .deleteEverywhere(editingItem.id);

                            if (dialogContext.mounted) {
                              Navigator.pop(dialogContext);
                            }
                          } catch (_) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: context.appDanger,
                                  content: Text(l10n.materialDeleteError),
                                ),
                              );
                            }
                          } finally {
                            if (context.mounted) {
                              setState(() => isDeleting = false);
                            }
                          }
                        },
                  icon: const Icon(Icons.delete_outline),
                  label: Text(l10n.deleteButton),
                ),
              TextButton(
                onPressed: isSaving || isDeleting
                    ? null
                    : () => Navigator.pop(dialogContext),
                child: Text(l10n.cancelButton),
              ),
              FilledButton(
                onPressed: isSaving || isDeleting
                    ? null
                    : () async {
                        final name = nameController.text.trim();
                        final type = typeController.text.trim();
                        final color = colorController.text.trim();
                        final unit = unitController.text.trim();
                        final stock =
                            double.tryParse(stockController.text.trim());
                        final minStock =
                            double.tryParse(minStockController.text.trim());

                        if (name.isEmpty ||
                            type.isEmpty ||
                            unit.isEmpty ||
                            stock == null ||
                            minStock == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: context.appDanger,
                              content: Text(l10n.materialValidationMessage),
                            ),
                          );
                          return;
                        }

                        try {
                          setState(() => isSaving = true);

                          if (editingItem == null) {
                            await ref
                                .read(materialsRepositoryProvider)
                                .addMaterial(
                                  name: name,
                                  type: type,
                                  color: color.isEmpty ? null : color,
                                  unit: unit,
                                  stock: stock,
                                  minStock: minStock,
                                );
                          } else {
                            await ref
                                .read(materialsRepositoryProvider)
                                .updateMaterial(
                                  id: editingItem.id,
                                  name: name,
                                  type: type,
                                  color: color.isEmpty ? null : color,
                                  unit: unit,
                                  stock: stock,
                                  minStock: minStock,
                                );
                          }
                          await ref
                              .read(materialsSyncServiceProvider)
                              .syncNow();

                          if (dialogContext.mounted) {
                            Navigator.pop(dialogContext);
                          }
                        } catch (_) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: context.appDanger,
                                content: Text(l10n.materialSaveError),
                              ),
                            );
                          }
                        } finally {
                          if (context.mounted) {
                            setState(() => isSaving = false);
                          }
                        }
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
