import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/features/orders/models/orders_filters_state.dart';
import 'package:handmade_business_app/features/orders/providers/orders_provider.dart';
import 'package:handmade_business_app/features/orders/providers/orders_sync_providers.dart';
import 'package:intl/intl.dart';

import '../../../app/theme/app_radii.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/theme_extensions.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../pricing_setup/providers/pricing_setup_providers.dart';
import '../models/order_view.dart';
import '../providers/orders_repository_provider.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final filters = ref.watch(ordersFiltersProvider);
    final filtersNotifier = ref.read(ordersFiltersProvider.notifier);
    final ordersAsync = ref.watch(filteredOrderViewsProvider);

    return Material(
      color: context.appBackground,
      child: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      label: l10n.searchOrdersLabel,
                      hintText: l10n.searchOrdersHint,
                      prefixIcon: Icons.search,
                      controller: TextEditingController.fromValue(
                        TextEditingValue(
                          text: filters.query,
                          selection: TextSelection.collapsed(
                            offset: filters.query.length,
                          ),
                        ),
                      ),
                      onChanged: filtersNotifier.setQuery,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  FilledButton.tonalIcon(
                    onPressed: () => _showFiltersSheet(context, ref),
                    icon: const Icon(Icons.tune),
                    label: Text(l10n.filtersTitle),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              if (_activeFilterLabels(context, filters).isNotEmpty)
                _ActiveFiltersBar(
                  labels: _activeFilterLabels(context, filters),
                  onClearAll: filtersNotifier.clearAll,
                ),
              if (_activeFilterLabels(context, filters).isNotEmpty)
                const SizedBox(height: AppSpacing.md),
              ordersAsync.when(
                data: (items) {
                  if (items.isEmpty) {
                    return AppCard(
                      child: Padding(
                        padding:
                            const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                        child: Text(
                          l10n.noOrdersFound,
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
                            child: _OrderCard(item: item),
                          ),
                        )
                        .toList(),
                  );
                },
                loading: () => const AppCard(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: Center(child: CircularProgressIndicator()),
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
              onPressed: () => _showManualOrderDialog(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.createManualOrderShort),
            ),
          ),
        ],
      ),
    );
  }

  List<String> _activeFilterLabels(BuildContext context, OrdersFiltersState f) {
    final l10n = AppLocalizations.of(context)!;
    final formatter =
        DateFormat.yMd(Localizations.localeOf(context).languageCode);

    final labels = <String>[];

    if (f.paymentStatus != null) {
      labels.add(
        '${l10n.paymentLabel}: ${_paymentLabel(l10n, f.paymentStatus!)}',
      );
    }
    if (f.orderStatus != null) {
      labels.add(
        '${l10n.orderStatusLabel}: ${_orderStatusLabel(l10n, f.orderStatus!)}',
      );
    }
    if (f.sourceType != null) {
      labels.add('${l10n.sourceLabel}: ${_sourceLabel(l10n, f.sourceType!)}');
    }
    if (f.fromDate != null) {
      labels.add('${l10n.fromDateLabel}: ${formatter.format(f.fromDate!)}');
    }
    if (f.toDate != null) {
      labels.add('${l10n.toDateLabel}: ${formatter.format(f.toDate!)}');
    }
    if (f.minPrice != null) {
      labels.add('${l10n.minPriceLabel}: \$${f.minPrice!.toStringAsFixed(0)}');
    }
    if (f.maxPrice != null) {
      labels.add('${l10n.maxPriceLabel}: \$${f.maxPrice!.toStringAsFixed(0)}');
    }

    return labels;
  }
}

class _OrderCard extends ConsumerWidget {
  const _OrderCard({required this.item});

  final OrderView item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final formatter =
        DateFormat.yMd(Localizations.localeOf(context).languageCode).add_jm();

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      onTap: () => showDialog<void>(
        context: context,
        builder: (_) => _EditOrderDialog(item: item),
      ),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.description,
              style: AppTextStyles.title.copyWith(
                color: context.appTextPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                _MetaChip(label: _sourceLabel(l10n, item.sourceType)),
                _StatusChip(
                  label: _paymentLabel(l10n, item.paymentStatus),
                  color: _paymentColor(context, item.paymentStatus),
                ),
                _StatusChip(
                  label: _orderStatusLabel(l10n, item.orderStatus),
                  color: _orderColor(context, item.orderStatus),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (item.productTypeName != null ||
                item.sizeName != null ||
                item.threadTypeName != null ||
                item.threadCount != null)
              Text(
                [
                  if (item.productTypeName != null) item.productTypeName!,
                  if (item.sizeName != null) item.sizeName!,
                  if (item.threadTypeName != null) item.threadTypeName!,
                  if (item.threadCount != null) 'x${item.threadCount}',
                ].join(' • '),
                style: AppTextStyles.subtitle.copyWith(
                  color: context.appTextSecondary,
                ),
              ),
            if (item.productTypeName != null ||
                item.sizeName != null ||
                item.threadTypeName != null ||
                item.threadCount != null)
              const SizedBox(height: AppSpacing.sm),
            Text(
              item.notes.trim().isEmpty ? l10n.noNotesLabel : item.notes,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.body.copyWith(
                color: context.appTextPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${l10n.createdAtLabel}: ${formatter.format(item.createdAt)}',
                    style: AppTextStyles.caption.copyWith(
                      color: context.appTextSecondary,
                    ),
                  ),
                ),
                Text(
                  item.finalCost == null
                      ? '—'
                      : '\$${item.finalCost!.toStringAsFixed(0)}',
                  style: AppTextStyles.headline.copyWith(
                    color: context.appPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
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
                Text(
                  '${l10n.byLabel}: ${item.updatedBy ?? item.createdBy ?? '—'}',
                  style: AppTextStyles.caption.copyWith(
                    color: context.appTextSecondary,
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

class _EditOrderDialog extends ConsumerStatefulWidget {
  const _EditOrderDialog({required this.item});

  final OrderView item;

  @override
  ConsumerState<_EditOrderDialog> createState() => _EditOrderDialogState();
}

class _EditOrderDialogState extends ConsumerState<_EditOrderDialog> {
  late final TextEditingController _descriptionController;
  late final TextEditingController _notesController;
  late final TextEditingController _finalCostOverrideController;
  late final TextEditingController _threadCountController;
  late final TextEditingController _manualAdjustmentController;

  late String _paymentStatus;
  late String _orderStatus;

  String? _productTypeId;
  String? _sizeId;
  String? _threadTypeId;

  late Set<String> _selectedAccessoryIds;
  late Set<String> _selectedAdditionIds;

  bool _saving = false;
  bool _deleting = false;
  bool _autoOverrideInitialized = false;

  @override
  void initState() {
    super.initState();
    final item = widget.item;

    _descriptionController = TextEditingController(text: item.description);
    _notesController = TextEditingController(text: item.notes);
    _finalCostOverrideController = TextEditingController();
    _threadCountController = TextEditingController(
      text: item.threadCount?.toString() ?? '',
    );
    _manualAdjustmentController = TextEditingController(
      text: item.manualAdjustment == null
          ? ''
          : item.manualAdjustment!.toStringAsFixed(0),
    );

    _paymentStatus = item.paymentStatus;
    _orderStatus = item.orderStatus;
    _productTypeId = item.productTypeId;
    _sizeId = item.sizeId;
    _threadTypeId = item.threadTypeId;

    _selectedAccessoryIds = _decodeIds(item.selectedAccessoryIdsJson).toSet();
    _selectedAdditionIds = _decodeIds(item.selectedAdditionIdsJson).toSet();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _notesController.dispose();
    _finalCostOverrideController.dispose();
    _threadCountController.dispose();
    _manualAdjustmentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final productTypes =
        ref.watch(pricingSetupProductTypesProvider).asData?.value ?? const [];
    final sizes =
        ref.watch(pricingSetupSizesProvider).asData?.value ?? const [];
    final threadTypes =
        ref.watch(pricingSetupThreadTypesProvider).asData?.value ?? const [];
    final accessories =
        ref.watch(pricingSetupAccessoriesProvider).asData?.value ?? const [];
    final additions =
        ref.watch(pricingSetupAdditionsProvider).asData?.value ?? const [];

    final relevantAccessories = accessories
        .where(
          (item) =>
              item.productTypeId == null ||
              item.productTypeId == _productTypeId,
        )
        .toList();

    final relevantAdditions = additions
        .where(
          (item) =>
              item.productTypeId == null ||
              item.productTypeId == _productTypeId,
        )
        .toList();

    _selectedAccessoryIds = _selectedAccessoryIds
        .where((id) => relevantAccessories.any((e) => e.id == id))
        .toSet();
    _selectedAdditionIds = _selectedAdditionIds
        .where((id) => relevantAdditions.any((e) => e.id == id))
        .toSet();

    final threadCount = int.tryParse(_threadCountController.text.trim()) ?? 1;
    final manualAdjustment =
        double.tryParse(_manualAdjustmentController.text.trim()) ?? 0;

    final baseCostAsync =
        (_productTypeId != null && _sizeId != null && _threadTypeId != null)
            ? ref.watch(_liveBaseCostProvider((
                _productTypeId!,
                _sizeId!,
                _threadTypeId!,
              )))
            : const AsyncData<double?>(null);

    final accessoryTotal = relevantAccessories
        .where((item) => _selectedAccessoryIds.contains(item.id))
        .fold<double>(0, (sum, item) => sum + item.price);

    final additionTotal = relevantAdditions
        .where((item) => _selectedAdditionIds.contains(item.id))
        .fold<double>(0, (sum, item) => sum + item.price);

    final baseCost = baseCostAsync.asData?.value;
    final computedTotal = baseCost == null
        ? null
        : (baseCost * threadCount) +
            accessoryTotal +
            additionTotal +
            manualAdjustment;

    if (!_autoOverrideInitialized) {
      _autoOverrideInitialized = true;
      _finalCostOverrideController.text = widget.item.finalCost == null
          ? ''
          : widget.item.finalCost!.toStringAsFixed(0);
    }

    return AlertDialog(
      backgroundColor: context.appSurface,
      insetPadding: const EdgeInsets.all(AppSpacing.md),
      title: Text(l10n.editOrderTitle),
      content: SizedBox(
        width: 620,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                controller: _descriptionController,
                label: l10n.orderDescriptionLabel,
                hintText: l10n.orderDescriptionHint,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _notesController,
                label: l10n.notesLabel,
                hintText: l10n.manualOrderNotesHint,
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                l10n.orderStructuredDetailsTitle,
                style: AppTextStyles.title.copyWith(
                  color: context.appTextPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: _productTypeId,
                dropdownColor: context.appSurfaceAlt,
                decoration: InputDecoration(labelText: l10n.productTypeLabel),
                items: productTypes
                    .map(
                      (item) => DropdownMenuItem<String>(
                        value: item.id,
                        child: Text(item.name),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _productTypeId = value),
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: _sizeId,
                dropdownColor: context.appSurfaceAlt,
                decoration: InputDecoration(labelText: l10n.sizeLabel),
                items: sizes
                    .map(
                      (item) => DropdownMenuItem<String>(
                        value: item.id,
                        child: Text(item.name),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _sizeId = value),
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: _threadTypeId,
                dropdownColor: context.appSurfaceAlt,
                decoration: InputDecoration(labelText: l10n.threadTypeLabel),
                items: threadTypes
                    .map(
                      (item) => DropdownMenuItem<String>(
                        value: item.id,
                        child: Text(item.name),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _threadTypeId = value),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _threadCountController,
                label: l10n.threadCountLabel,
                hintText: '1',
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _manualAdjustmentController,
                label: l10n.manualAdjustmentLabel,
                hintText: l10n.manualAdjustmentHint,
                prefixIcon: Icons.tune,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.accessoriesLabel,
                style: AppTextStyles.label.copyWith(
                  color: context.appTextPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: relevantAccessories.map((item) {
                  final selected = _selectedAccessoryIds.contains(item.id);
                  return FilterChip(
                    label: Text(
                      '${item.name} (+\$${item.price.toStringAsFixed(0)})',
                    ),
                    selected: selected,
                    onSelected: (_) {
                      setState(() {
                        if (selected) {
                          _selectedAccessoryIds.remove(item.id);
                        } else {
                          _selectedAccessoryIds.add(item.id);
                        }
                      });
                    },
                    selectedColor: context.appPrimarySoft,
                    side: BorderSide(color: context.appBorder),
                    backgroundColor: context.appSurfaceAlt,
                    labelStyle: AppTextStyles.label.copyWith(
                      color: context.appTextPrimary,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.additionsLabel,
                style: AppTextStyles.label.copyWith(
                  color: context.appTextPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: relevantAdditions.map((item) {
                  final selected = _selectedAdditionIds.contains(item.id);
                  return FilterChip(
                    label: Text(
                      '${item.name} (+\$${item.price.toStringAsFixed(0)})',
                    ),
                    selected: selected,
                    onSelected: (_) {
                      setState(() {
                        if (selected) {
                          _selectedAdditionIds.remove(item.id);
                        } else {
                          _selectedAdditionIds.add(item.id);
                        }
                      });
                    },
                    selectedColor: context.appPrimarySoft,
                    side: BorderSide(color: context.appBorder),
                    backgroundColor: context.appSurfaceAlt,
                    labelStyle: AppTextStyles.label.copyWith(
                      color: context.appTextPrimary,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: _paymentStatus,
                dropdownColor: context.appSurfaceAlt,
                decoration: InputDecoration(labelText: l10n.paymentLabel),
                items: [
                  DropdownMenuItem(
                    value: 'not_paid',
                    child: Text(l10n.notPaidLabel),
                  ),
                  DropdownMenuItem(
                    value: 'deposit',
                    child: Text(l10n.depositLabel),
                  ),
                  DropdownMenuItem(
                    value: 'paid',
                    child: Text(l10n.paidLabel),
                  ),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  setState(() => _paymentStatus = value);
                },
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: _orderStatus,
                dropdownColor: context.appSurfaceAlt,
                decoration: InputDecoration(labelText: l10n.orderStatusLabel),
                items: [
                  DropdownMenuItem(
                    value: 'new',
                    child: Text(l10n.orderStatusNew),
                  ),
                  DropdownMenuItem(
                    value: 'in_progress',
                    child: Text(l10n.orderStatusInProgress),
                  ),
                  DropdownMenuItem(
                    value: 'done',
                    child: Text(l10n.orderStatusDone),
                  ),
                  DropdownMenuItem(
                    value: 'shipped',
                    child: Text(l10n.orderStatusShipped),
                  ),
                  DropdownMenuItem(
                    value: 'cancelled',
                    child: Text(l10n.orderStatusCancelled),
                  ),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  setState(() => _orderStatus = value);
                },
              ),
              const SizedBox(height: AppSpacing.md),
              _PricingPreviewBlock(
                baseCostAsync: baseCostAsync,
                threadCount: threadCount,
                accessoryTotal: accessoryTotal,
                additionTotal: additionTotal,
                manualAdjustment: manualAdjustment,
                computedTotal: computedTotal,
                finalCostController: _finalCostOverrideController,
                onChanged: () => setState(() {}),
              ),
              const SizedBox(height: AppSpacing.lg),
              _MetadataBlock(item: widget.item),
            ],
          ),
        ),
      ),
      actions: [
        TextButton.icon(
          onPressed: _deleting
              ? null
              : () async {
                  final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: Text(l10n.deleteOrderTitle),
                          content: Text(l10n.deleteOrderMessage),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, false),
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
                    setState(() => _deleting = true);
                    await ref
                        .read(ordersSyncServiceProvider)
                        .deleteEverywhere(widget.item.id);
                    if (mounted) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.orderDeletedSuccess)),
                      );
                    }
                  } catch (_) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: context.appDanger,
                          content: Text(l10n.orderDeleteError),
                        ),
                      );
                    }
                  } finally {
                    if (mounted) {
                      setState(() => _deleting = false);
                    }
                  }
                },
          icon: const Icon(Icons.delete_outline),
          label: Text(l10n.deleteButton),
        ),
        TextButton(
          onPressed: _saving || _deleting ? null : () => Navigator.pop(context),
          child: Text(l10n.cancelButton),
        ),
        FilledButton(
          onPressed: _saving || _deleting
              ? null
              : () async {
                  final description = _descriptionController.text.trim();
                  if (description.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: context.appDanger,
                        content: Text(l10n.manualOrderValidationMessage),
                      ),
                    );
                    return;
                  }

                  final threadCountValue =
                      int.tryParse(_threadCountController.text.trim());
                  final manualAdjustmentValue =
                      double.tryParse(_manualAdjustmentController.text.trim());
                  final finalCostValue =
                      double.tryParse(_finalCostOverrideController.text.trim());

                  final baseCostValue = (_productTypeId != null &&
                          _sizeId != null &&
                          _threadTypeId != null)
                      ? await ref.read(ordersRepositoryProvider).getBaseCost(
                            productTypeId: _productTypeId!,
                            sizeId: _sizeId!,
                            threadTypeId: _threadTypeId!,
                          )
                      : null;

                  try {
                    setState(() => _saving = true);

                    await ref.read(ordersRepositoryProvider).updateOrder(
                          orderId: widget.item.id,
                          description: description,
                          notes: _notesController.text.trim(),
                          productTypeId: _productTypeId,
                          sizeId: _sizeId,
                          threadTypeId: _threadTypeId,
                          threadCount: threadCountValue,
                          selectedAccessoryIds: _selectedAccessoryIds.toList(),
                          selectedAdditionIds: _selectedAdditionIds.toList(),
                          manualAdjustment: manualAdjustmentValue,
                          baseCost: baseCostValue,
                          finalCost: finalCostValue,
                          paymentStatus: _paymentStatus,
                          orderStatus: _orderStatus,
                        );

                    await ref.read(ordersSyncServiceProvider).syncNow();

                    if (mounted) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.orderUpdatedSuccess)),
                      );
                    }
                  } catch (_) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: context.appDanger,
                          content: Text(l10n.orderUpdateError),
                        ),
                      );
                    }
                  } finally {
                    if (mounted) {
                      setState(() => _saving = false);
                    }
                  }
                },
          child: Text(_saving ? l10n.savingButton : l10n.saveButton),
        ),
      ],
    );
  }

  List<String> _decodeIds(String? jsonValue) {
    if (jsonValue == null || jsonValue.trim().isEmpty) return [];
    final raw = jsonDecode(jsonValue) as List<dynamic>;
    return raw.map((e) => e.toString()).toList();
  }
}

final _liveBaseCostProvider =
    FutureProvider.family<double?, (String, String, String)>((ref, ids) {
  final repository = ref.read(ordersRepositoryProvider);
  return repository.getBaseCost(
    productTypeId: ids.$1,
    sizeId: ids.$2,
    threadTypeId: ids.$3,
  );
});

class _PricingPreviewBlock extends StatelessWidget {
  const _PricingPreviewBlock({
    required this.baseCostAsync,
    required this.threadCount,
    required this.accessoryTotal,
    required this.additionTotal,
    required this.manualAdjustment,
    required this.computedTotal,
    required this.finalCostController,
    required this.onChanged,
  });

  final AsyncValue<double?> baseCostAsync;
  final int threadCount;
  final double accessoryTotal;
  final double additionTotal;
  final double manualAdjustment;
  final double? computedTotal;
  final TextEditingController finalCostController;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final baseCost = baseCostAsync.asData?.value;

    return Container(
      width: double.infinity,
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
            l10n.pricingSummaryTitle,
            style: AppTextStyles.title.copyWith(
              color: context.appTextPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _SummaryLine(
            label: l10n.baseCostLabel,
            value: baseCost == null ? '—' : '\$${baseCost.toStringAsFixed(0)}',
          ),
          _SummaryLine(
            label: l10n.baseCostTimesCount,
            value: baseCost == null
                ? '—'
                : '\$${(baseCost * threadCount).toStringAsFixed(0)}',
          ),
          _SummaryLine(
            label: l10n.accessoriesLabel,
            value: '\$${accessoryTotal.toStringAsFixed(0)}',
          ),
          _SummaryLine(
            label: l10n.additionsLabel,
            value: '\$${additionTotal.toStringAsFixed(0)}',
          ),
          _SummaryLine(
            label: l10n.manualAdjustmentLabel,
            value: '\$${manualAdjustment.toStringAsFixed(0)}',
          ),
          _SummaryLine(
            label: l10n.computedTotalLabel,
            value: computedTotal == null
                ? '—'
                : '\$${computedTotal!.toStringAsFixed(0)}',
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: finalCostController,
            label: l10n.finalCostLabel,
            hintText: computedTotal == null
                ? l10n.finalCostOverrideHint
                : computedTotal!.toStringAsFixed(0),
            prefixIcon: Icons.attach_money,
            onChanged: (_) => onChanged(),
          ),
        ],
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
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
            style: AppTextStyles.body.copyWith(
              color: context.appTextPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetadataBlock extends StatelessWidget {
  const _MetadataBlock({required this.item});

  final OrderView item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatter =
        DateFormat.yMd(Localizations.localeOf(context).languageCode).add_jm();

    return Container(
      width: double.infinity,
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
            l10n.orderMetadataTitle,
            style: AppTextStyles.title.copyWith(
              color: context.appTextPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _DetailLine(
            label: l10n.createdAtLabel,
            value: formatter.format(item.createdAt),
          ),
          _DetailLine(
            label: l10n.updatedAtLabel,
            value: formatter.format(item.updatedAt),
          ),
          _DetailLine(
            label: l10n.createdByLabel,
            value: item.createdBy ?? '—',
          ),
          _DetailLine(
            label: l10n.updatedByLabel,
            value: item.updatedBy ?? '—',
          ),
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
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
            style: AppTextStyles.body.copyWith(
              color: context.appTextPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveFiltersBar extends StatelessWidget {
  const _ActiveFiltersBar({
    required this.labels,
    required this.onClearAll,
  });

  final List<String> labels;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.activeFiltersTitle,
                  style: AppTextStyles.title.copyWith(
                    color: context.appTextPrimary,
                  ),
                ),
              ),
              TextButton(
                onPressed: onClearAll,
                child: Text(l10n.clearFiltersButton),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: labels
                .map(
                  (label) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: context.appPrimarySoft,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      border: Border.all(color: context.appBorder),
                    ),
                    child: Text(
                      label,
                      style: AppTextStyles.label.copyWith(
                        color: context.appPrimary,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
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

String _sourceLabel(AppLocalizations l10n, String value) {
  switch (value) {
    case 'manual':
      return l10n.sourceManual;
    case 'pricing':
      return l10n.sourcePricing;
    case 'template':
      return l10n.sourceTemplate;
    default:
      return value;
  }
}

String _paymentLabel(AppLocalizations l10n, String value) {
  switch (value) {
    case 'not_paid':
      return l10n.notPaidLabel;
    case 'deposit':
      return l10n.depositLabel;
    case 'paid':
      return l10n.paidLabel;
    default:
      return value;
  }
}

String _orderStatusLabel(AppLocalizations l10n, String value) {
  switch (value) {
    case 'new':
      return l10n.orderStatusNew;
    case 'in_progress':
      return l10n.orderStatusInProgress;
    case 'done':
      return l10n.orderStatusDone;
    case 'shipped':
      return l10n.orderStatusShipped;
    case 'cancelled':
      return l10n.orderStatusCancelled;
    default:
      return value;
  }
}

Color _paymentColor(BuildContext context, String value) {
  switch (value) {
    case 'paid':
      return context.appSuccess;
    case 'deposit':
      return context.appWarning;
    case 'not_paid':
    default:
      return context.appDanger;
  }
}

Color _orderColor(BuildContext context, String value) {
  switch (value) {
    case 'done':
    case 'shipped':
      return context.appSuccess;
    case 'in_progress':
      return context.appWarning;
    case 'cancelled':
      return context.appDanger;
    case 'new':
    default:
      return context.appPrimary;
  }
}

Future<void> _showFiltersSheet(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context)!;
  final current = ref.read(ordersFiltersProvider);
  final notifier = ref.read(ordersFiltersProvider.notifier);

  final minController = TextEditingController(
    text: current.minPrice == null ? '' : current.minPrice!.toStringAsFixed(0),
  );
  final maxController = TextEditingController(
    text: current.maxPrice == null ? '' : current.maxPrice!.toStringAsFixed(0),
  );

  String? payment = current.paymentStatus;
  String? status = current.orderStatus;
  String? source = current.sourceType;
  DateTime? fromDate = current.fromDate;
  DateTime? toDate = current.toDate;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.appSurface,
    builder: (sheetContext) {
      return StatefulBuilder(
        builder: (context, setState) {
          Future<void> pickFromDate() async {
            final picked = await showDatePicker(
              context: context,
              initialDate: fromDate ?? DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime(2100),
            );
            if (picked == null) return;
            setState(() {
              fromDate = DateTime(picked.year, picked.month, picked.day);
            });
          }

          Future<void> pickToDate() async {
            final picked = await showDatePicker(
              context: context,
              initialDate: toDate ?? DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime(2100),
            );
            if (picked == null) return;
            setState(() {
              toDate = DateTime(picked.year, picked.month, picked.day);
            });
          }

          final formatter =
              DateFormat.yMd(Localizations.localeOf(context).languageCode);

          return Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              MediaQuery.of(context).viewInsets.bottom + AppSpacing.md,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.filtersTitle,
                    style: AppTextStyles.headline.copyWith(
                      color: context.appTextPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(l10n.paymentLabel, style: AppTextStyles.label),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      _SheetChip(
                        label: l10n.filterAll,
                        selected: payment == null,
                        onTap: () => setState(() => payment = null),
                      ),
                      _SheetChip(
                        label: l10n.notPaidLabel,
                        selected: payment == 'not_paid',
                        onTap: () => setState(() => payment = 'not_paid'),
                      ),
                      _SheetChip(
                        label: l10n.depositLabel,
                        selected: payment == 'deposit',
                        onTap: () => setState(() => payment = 'deposit'),
                      ),
                      _SheetChip(
                        label: l10n.paidLabel,
                        selected: payment == 'paid',
                        onTap: () => setState(() => payment = 'paid'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(l10n.orderStatusLabel, style: AppTextStyles.label),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      _SheetChip(
                        label: l10n.filterAll,
                        selected: status == null,
                        onTap: () => setState(() => status = null),
                      ),
                      _SheetChip(
                        label: l10n.orderStatusNew,
                        selected: status == 'new',
                        onTap: () => setState(() => status = 'new'),
                      ),
                      _SheetChip(
                        label: l10n.orderStatusInProgress,
                        selected: status == 'in_progress',
                        onTap: () => setState(() => status = 'in_progress'),
                      ),
                      _SheetChip(
                        label: l10n.orderStatusDone,
                        selected: status == 'done',
                        onTap: () => setState(() => status = 'done'),
                      ),
                      _SheetChip(
                        label: l10n.orderStatusShipped,
                        selected: status == 'shipped',
                        onTap: () => setState(() => status = 'shipped'),
                      ),
                      _SheetChip(
                        label: l10n.orderStatusCancelled,
                        selected: status == 'cancelled',
                        onTap: () => setState(() => status = 'cancelled'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(l10n.sourceLabel, style: AppTextStyles.label),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      _SheetChip(
                        label: l10n.filterAll,
                        selected: source == null,
                        onTap: () => setState(() => source = null),
                      ),
                      _SheetChip(
                        label: l10n.sourceManual,
                        selected: source == 'manual',
                        onTap: () => setState(() => source = 'manual'),
                      ),
                      _SheetChip(
                        label: l10n.sourcePricing,
                        selected: source == 'pricing',
                        onTap: () => setState(() => source = 'pricing'),
                      ),
                      _SheetChip(
                        label: l10n.sourceTemplate,
                        selected: source == 'template',
                        onTap: () => setState(() => source = 'template'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: pickFromDate,
                          borderRadius: BorderRadius.circular(AppRadii.md),
                          child: Container(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            decoration: BoxDecoration(
                              color: context.appSurfaceAlt,
                              borderRadius: BorderRadius.circular(AppRadii.md),
                              border: Border.all(color: context.appBorder),
                            ),
                            child: Text(
                              fromDate == null
                                  ? l10n.fromDateLabel
                                  : '${l10n.fromDateLabel}: ${formatter.format(fromDate!)}',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: InkWell(
                          onTap: pickToDate,
                          borderRadius: BorderRadius.circular(AppRadii.md),
                          child: Container(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            decoration: BoxDecoration(
                              color: context.appSurfaceAlt,
                              borderRadius: BorderRadius.circular(AppRadii.md),
                              border: Border.all(color: context.appBorder),
                            ),
                            child: Text(
                              toDate == null
                                  ? l10n.toDateLabel
                                  : '${l10n.toDateLabel}: ${formatter.format(toDate!)}',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: minController,
                          label: l10n.minPriceLabel,
                          hintText: l10n.priceHint,
                          prefixIcon: Icons.attach_money,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: AppTextField(
                          controller: maxController,
                          label: l10n.maxPriceLabel,
                          hintText: l10n.priceHint,
                          prefixIcon: Icons.attach_money,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            notifier.clearAll();
                            Navigator.pop(context);
                          },
                          child: Text(l10n.clearFiltersButton),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: FilledButton(
                          onPressed: () {
                            notifier.setPaymentStatus(payment);
                            notifier.setOrderStatus(status);
                            notifier.setSourceType(source);
                            notifier.setFromDate(fromDate);
                            notifier.setToDate(toDate);
                            notifier.setMinPrice(
                              minController.text.trim().isEmpty
                                  ? null
                                  : double.tryParse(minController.text.trim()),
                            );
                            notifier.setMaxPrice(
                              maxController.text.trim().isEmpty
                                  ? null
                                  : double.tryParse(maxController.text.trim()),
                            );
                            Navigator.pop(context);
                          },
                          child: Text(l10n.applyFiltersButton),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

class _SheetChip extends StatelessWidget {
  const _SheetChip({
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

Future<void> _showManualOrderDialog(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context)!;
  final descriptionController = TextEditingController();
  final notesController = TextEditingController();
  final priceController = TextEditingController();

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      String paymentStatus = 'not_paid';
      String orderStatus = 'new';
      bool isSaving = false;

      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: context.appSurface,
            title: Text(l10n.createManualOrderTitle),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppTextField(
                    controller: descriptionController,
                    label: l10n.orderDescriptionLabel,
                    hintText: l10n.orderDescriptionHint,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    controller: notesController,
                    label: l10n.notesLabel,
                    hintText: l10n.manualOrderNotesHint,
                    maxLines: 3,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    controller: priceController,
                    label: l10n.finalCostLabel,
                    hintText: l10n.manualOrderPriceHint,
                    prefixIcon: Icons.attach_money,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    value: paymentStatus,
                    dropdownColor: context.appSurfaceAlt,
                    decoration: InputDecoration(labelText: l10n.paymentLabel),
                    items: [
                      DropdownMenuItem(
                        value: 'not_paid',
                        child: Text(l10n.notPaidLabel),
                      ),
                      DropdownMenuItem(
                        value: 'deposit',
                        child: Text(l10n.depositLabel),
                      ),
                      DropdownMenuItem(
                        value: 'paid',
                        child: Text(l10n.paidLabel),
                      ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() => paymentStatus = value);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    value: orderStatus,
                    dropdownColor: context.appSurfaceAlt,
                    decoration:
                        InputDecoration(labelText: l10n.orderStatusLabel),
                    items: [
                      DropdownMenuItem(
                        value: 'new',
                        child: Text(l10n.orderStatusNew),
                      ),
                      DropdownMenuItem(
                        value: 'in_progress',
                        child: Text(l10n.orderStatusInProgress),
                      ),
                      DropdownMenuItem(
                        value: 'done',
                        child: Text(l10n.orderStatusDone),
                      ),
                      DropdownMenuItem(
                        value: 'shipped',
                        child: Text(l10n.orderStatusShipped),
                      ),
                      DropdownMenuItem(
                        value: 'cancelled',
                        child: Text(l10n.orderStatusCancelled),
                      ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() => orderStatus = value);
                    },
                  ),
                ],
              ),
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
                        final description = descriptionController.text.trim();
                        final notes = notesController.text.trim();
                        final finalCost =
                            double.tryParse(priceController.text.trim());

                        if (description.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: context.appDanger,
                              content: Text(l10n.manualOrderValidationMessage),
                            ),
                          );
                          return;
                        }

                        try {
                          setState(() => isSaving = true);

                          await ref
                              .read(ordersRepositoryProvider)
                              .createManualOrder(
                                description: description,
                                notes: notes,
                                finalCost: finalCost,
                                paymentStatus: paymentStatus,
                                orderStatus: orderStatus,
                              );
                          await ref.read(ordersSyncServiceProvider).syncNow();

                          if (dialogContext.mounted) {
                            Navigator.pop(dialogContext);
                          }

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(l10n.manualOrderCreatedSuccess),
                              ),
                            );
                          }
                        } catch (_) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: context.appDanger,
                                content: Text(l10n.manualOrderCreateError),
                              ),
                            );
                          }
                        } finally {
                          if (context.mounted) {
                            setState(() => isSaving = false);
                          }
                        }
                      },
                child: Text(isSaving ? l10n.savingButton : l10n.createButton),
              ),
            ],
          );
        },
      );
    },
  );
}
