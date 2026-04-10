// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:handmade_business_app/core/database/app_database.dart' hide Material;
// import 'package:handmade_business_app/features/pricing_setup/models/base_price_view_model.dart';

// import '../../../app/theme/app_colors.dart';
// import '../../../app/theme/app_spacing.dart';
// import '../../../app/theme/app_text_styles.dart';
// import '../../../shared/widgets/app_card.dart';
// import '../../../shared/widgets/app_scaffold.dart';
// import '../../../shared/widgets/app_text_field.dart';
// import '../../pricing_setup/providers/pricing_setup_providers.dart';
// import '../../pricing_setup/providers/pricing_setup_repository_provider.dart';
// import '../widgets/setup_section_header.dart';

// class PricingSetupScreen extends ConsumerWidget {
//   const PricingSetupScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return DefaultTabController(
//       length: 6,
//       child: AppScaffold(
//         title: 'Pricing Setup',
//         bodyPadding: EdgeInsets.zero,
//         body: Column(
//           children: [
//             Material(
//               color: AppColors.background,
//               child: TabBar(
//                 isScrollable: true,
//                 tabAlignment: TabAlignment.start,
//                 dividerColor: AppColors.divider,
//                 labelColor: AppColors.primary,
//                 unselectedLabelColor: AppColors.textSecondary,
//                 indicatorColor: AppColors.primary,
//                 tabs: const [
//                   Tab(text: 'Product Types'),
//                   Tab(text: 'Sizes'),
//                   Tab(text: 'Thread Types'),
//                   Tab(text: 'Base Prices'),
//                   Tab(text: 'Accessories'),
//                   Tab(text: 'Additions'),
//                 ],
//               ),
//             ),
//             const Expanded(
//               child: TabBarView(
//                 children: [
//                   _ProductTypesTab(),
//                   _SizesTab(),
//                   _ThreadTypesTab(),
//                   _BasePricesTab(),
//                   _AccessoriesTab(),
//                   _AdditionsTab(),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _ProductTypesTab extends ConsumerWidget {
//   const _ProductTypesTab();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final items = ref.watch(pricingSetupProductTypesProvider);

//     return _NamedItemsBody(
//       title: 'Product Types',
//       subtitle: 'Define product categories like bag, curtain, accessory.',
//       actionLabel: 'Add',
//       asyncItems: items.whenData(
//         (value) => value.map((e) => e.name).toList(),
//       ),
//       onAddPressed: () => _showSimpleNameDialog(
//         context: context,
//         title: 'Add Product Type',
//         fieldLabel: 'Product type name',
//         onSubmit: (value) async {
//           await ref
//               .read(pricingSetupRepositoryProvider)
//               .addProductType(value.trim());
//         },
//       ),
//     );
//   }
// }

// class _SizesTab extends ConsumerWidget {
//   const _SizesTab();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final items = ref.watch(pricingSetupSizesProvider);

//     return _NamedItemsBody(
//       title: 'Sizes',
//       subtitle: 'Add sizes used by your pricing combinations.',
//       actionLabel: 'Add',
//       asyncItems: items.whenData(
//         (value) => value.map((e) => e.name).toList(),
//       ),
//       onAddPressed: () => _showSimpleNameDialog(
//         context: context,
//         title: 'Add Size',
//         fieldLabel: 'Size name',
//         onSubmit: (value) async {
//           await ref.read(pricingSetupRepositoryProvider).addSize(value.trim());
//         },
//       ),
//     );
//   }
// }

// class _ThreadTypesTab extends ConsumerWidget {
//   const _ThreadTypesTab();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final items = ref.watch(pricingSetupThreadTypesProvider);

//     return _NamedItemsBody(
//       title: 'Thread Types',
//       subtitle: 'Add thread/material types used in pricing.',
//       actionLabel: 'Add',
//       asyncItems: items.whenData(
//         (value) => value.map((e) => e.name).toList(),
//       ),
//       onAddPressed: () => _showSimpleNameDialog(
//         context: context,
//         title: 'Add Thread Type',
//         fieldLabel: 'Thread type name',
//         onSubmit: (value) async {
//           await ref
//               .read(pricingSetupRepositoryProvider)
//               .addThreadType(value.trim());
//         },
//       ),
//     );
//   }
// }

// class _BasePricesTab extends ConsumerWidget {
//   const _BasePricesTab();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final basePrices = ref.watch(pricingSetupBasePricesProvider);
//     final productTypes = ref.watch(pricingSetupProductTypesProvider);
//     final sizes = ref.watch(pricingSetupSizesProvider);
//     final threadTypes = ref.watch(pricingSetupThreadTypesProvider);

//     final canOpenDialog = productTypes.asData?.value.isNotEmpty == true &&
//         sizes.asData?.value.isNotEmpty == true &&
//         threadTypes.asData?.value.isNotEmpty == true;

//     return ListView(
//       padding: const EdgeInsets.all(AppSpacing.md),
//       children: [
//         AppCard(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SetupSectionHeader(
//                 title: 'Base Prices',
//                 subtitle:
//                     'The core rule: (product type + size + thread type) → base cost.',
//                 actionLabel: 'Add',
//                 onPressed: () async {
//                   if (!canOpenDialog) {
//                     _showErrorSnackBar(
//                       context,
//                       'Add product types, sizes, and thread types first.',
//                     );
//                     return;
//                   }

//                   await _showBasePriceDialog(
//                     context: context,
//                     ref: ref,
//                   );
//                 },
//               ),
//               const SizedBox(height: AppSpacing.md),
//               const Text(
//                 'This screen defines the foundation of pricing. The same size can have different base costs depending on thread type.',
//                 style: AppTextStyles.subtitle,
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: AppSpacing.md),
//         basePrices.when(
//           data: (items) {
//             if (items.isEmpty) {
//               return const _EmptySetupState(
//                 message: 'No base prices yet. Add your first combination.',
//               );
//             }

//             return Column(
//               children: items
//                   .map(
//                     (item) => Padding(
//                       padding: const EdgeInsets.only(bottom: AppSpacing.md),
//                       child: _BasePriceCard(item: item),
//                     ),
//                   )
//                   .toList(),
//             );
//           },
//           loading: () => const _LoadingCard(),
//           error: (error, stackTrace) => _ErrorCard(error: error.toString()),
//         ),
//       ],
//     );
//   }
// }

// class _AccessoriesTab extends ConsumerWidget {
//   const _AccessoriesTab();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final accessories = ref.watch(pricingSetupAccessoriesProvider);
//     final productTypes = ref.watch(pricingSetupProductTypesProvider);

//     return ListView(
//       padding: const EdgeInsets.all(AppSpacing.md),
//       children: [
//         AppCard(
//           child: SetupSectionHeader(
//             title: 'Accessories',
//             subtitle: 'Add optional paid accessories like chain, zipper, strap.',
//             actionLabel: 'Add',
//             onPressed: () async {
//               final productTypeRows = productTypes.asData?.value ?? [];
//               await _showPricedItemDialog(
//                 context: context,
//                 title: 'Add Accessory',
//                 productTypes: productTypeRows,
//                 onSubmit: ({required name, required price, productTypeId}) async {
//                   await ref.read(pricingSetupRepositoryProvider).addAccessory(
//                         name: name,
//                         price: price,
//                         productTypeId: productTypeId,
//                       );
//                 },
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: AppSpacing.md),
//         accessories.when(
//           data: (items) {
//             if (items.isEmpty) {
//               return const _EmptySetupState(
//                 message: 'No accessories yet.',
//               );
//             }

//             return Column(
//               children: items
//                   .map(
//                     (item) => Padding(
//                       padding: const EdgeInsets.only(bottom: AppSpacing.md),
//                       child: AppCard(
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(item.name, style: AppTextStyles.title),
//                                   const SizedBox(height: AppSpacing.xxs),
//                                   Text(
//                                     item.productTypeId == null
//                                         ? 'All product types'
//                                         : 'Linked to a specific product type',
//                                     style: AppTextStyles.subtitle,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Text(
//                               '\$${item.price.toStringAsFixed(0)}',
//                               style: AppTextStyles.headline
//                                   .copyWith(color: AppColors.primary),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   )
//                   .toList(),
//             );
//           },
//           loading: () => const _LoadingCard(),
//           error: (error, stackTrace) => _ErrorCard(error: error.toString()),
//         ),
//       ],
//     );
//   }
// }

// class _AdditionsTab extends ConsumerWidget {
//   const _AdditionsTab();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final additions = ref.watch(pricingSetupAdditionsProvider);
//     final productTypes = ref.watch(pricingSetupProductTypesProvider);

//     return ListView(
//       padding: const EdgeInsets.all(AppSpacing.md),
//       children: [
//         AppCard(
//           child: SetupSectionHeader(
//             title: 'Handmade Additions',
//             subtitle: 'Add handmade paid extras like beads, embroidery, fringe.',
//             actionLabel: 'Add',
//             onPressed: () async {
//               final productTypeRows = productTypes.asData?.value ?? [];
//               await _showPricedItemDialog(
//                 context: context,
//                 title: 'Add Addition',
//                 productTypes: productTypeRows,
//                 onSubmit: ({required name, required price, productTypeId}) async {
//                   await ref.read(pricingSetupRepositoryProvider).addAddition(
//                         name: name,
//                         price: price,
//                         productTypeId: productTypeId,
//                       );
//                 },
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: AppSpacing.md),
//         additions.when(
//           data: (items) {
//             if (items.isEmpty) {
//               return const _EmptySetupState(
//                 message: 'No additions yet.',
//               );
//             }

//             return Column(
//               children: items
//                   .map(
//                     (item) => Padding(
//                       padding: const EdgeInsets.only(bottom: AppSpacing.md),
//                       child: AppCard(
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(item.name, style: AppTextStyles.title),
//                                   const SizedBox(height: AppSpacing.xxs),
//                                   Text(
//                                     item.productTypeId == null
//                                         ? 'All product types'
//                                         : 'Linked to a specific product type',
//                                     style: AppTextStyles.subtitle,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Text(
//                               '\$${item.price.toStringAsFixed(0)}',
//                               style: AppTextStyles.headline
//                                   .copyWith(color: AppColors.primary),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   )
//                   .toList(),
//             );
//           },
//           loading: () => const _LoadingCard(),
//           error: (error, stackTrace) => _ErrorCard(error: error.toString()),
//         ),
//       ],
//     );
//   }
// }

// class _NamedItemsBody extends StatelessWidget {
//   const _NamedItemsBody({
//     required this.title,
//     required this.subtitle,
//     required this.actionLabel,
//     required this.asyncItems,
//     required this.onAddPressed,
//   });

//   final String title;
//   final String subtitle;
//   final String actionLabel;
//   final AsyncValue<List<String>> asyncItems;
//   final VoidCallback onAddPressed;

//   @override
//   Widget build(BuildContext context) {
//     return ListView(
//       padding: const EdgeInsets.all(AppSpacing.md),
//       children: [
//         AppCard(
//           child: SetupSectionHeader(
//             title: title,
//             subtitle: subtitle,
//             actionLabel: actionLabel,
//             onPressed: onAddPressed,
//           ),
//         ),
//         const SizedBox(height: AppSpacing.md),
//         asyncItems.when(
//           data: (items) {
//             if (items.isEmpty) {
//               return const _EmptySetupState(
//                 message: 'No items yet.',
//               );
//             }

//             return Column(
//               children: items
//                   .map(
//                     (item) => Padding(
//                       padding: const EdgeInsets.only(bottom: AppSpacing.md),
//                       child: AppCard(
//                         child: Text(item, style: AppTextStyles.title),
//                       ),
//                     ),
//                   )
//                   .toList(),
//             );
//           },
//           loading: () => const _LoadingCard(),
//           error: (error, stackTrace) => _ErrorCard(error: error.toString()),
//         ),
//       ],
//     );
//   }
// }

// class _BasePriceCard extends StatelessWidget {
//   const _BasePriceCard({required this.item});

//   final BasePriceView item;

//   @override
//   Widget build(BuildContext context) {
//     return AppCard(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             item.productTypeName,
//             style: AppTextStyles.title,
//           ),
//           const SizedBox(height: AppSpacing.xs),
//           Wrap(
//             spacing: AppSpacing.xs,
//             runSpacing: AppSpacing.xs,
//             children: [
//               _MetaChip(label: item.sizeName),
//               _MetaChip(label: item.threadTypeName),
//             ],
//           ),
//           const SizedBox(height: AppSpacing.md),
//           Row(
//             children: [
//               Text('Base Cost', style: AppTextStyles.subtitle),
//               const Spacer(),
//               Text(
//                 '\$${item.baseCost.toStringAsFixed(0)}',
//                 style:
//                     AppTextStyles.headline.copyWith(color: AppColors.primary),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _MetaChip extends StatelessWidget {
//   const _MetaChip({required this.label});

//   final String label;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: AppSpacing.sm,
//         vertical: AppSpacing.xs,
//       ),
//       decoration: BoxDecoration(
//         color: AppColors.surfaceAlt,
//         borderRadius: BorderRadius.circular(999),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Text(label, style: AppTextStyles.label),
//     );
//   }
// }

// class _EmptySetupState extends StatelessWidget {
//   const _EmptySetupState({required this.message});

//   final String message;

//   @override
//   Widget build(BuildContext context) {
//     return AppCard(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
//         child: Text(message, style: AppTextStyles.subtitle),
//       ),
//     );
//   }
// }

// class _LoadingCard extends StatelessWidget {
//   const _LoadingCard();

//   @override
//   Widget build(BuildContext context) {
//     return const AppCard(
//       child: Padding(
//         padding: EdgeInsets.all(AppSpacing.lg),
//         child: Center(
//           child: CircularProgressIndicator(),
//         ),
//       ),
//     );
//   }
// }

// class _ErrorCard extends StatelessWidget {
//   const _ErrorCard({required this.error});

//   final String error;

//   @override
//   Widget build(BuildContext context) {
//     return AppCard(
//       child: Text(
//         error,
//         style: AppTextStyles.body.copyWith(color: AppColors.danger),
//       ),
//     );
//   }
// }

// Future<void> _showSimpleNameDialog({
//   required BuildContext context,
//   required String title,
//   required String fieldLabel,
//   required Future<void> Function(String value) onSubmit,
// }) async {
//   final controller = TextEditingController();

//   await showDialog<void>(
//     context: context,
//     builder: (dialogContext) {
//       bool isSaving = false;

//       return StatefulBuilder(
//         builder: (context, setState) {
//           return AlertDialog(
//             backgroundColor: AppColors.surface,
//             title: Text(title),
//             content: AppTextField(
//               controller: controller,
//               label: fieldLabel,
//               hintText: 'Enter name',
//             ),
//             actions: [
//               TextButton(
//                 onPressed: isSaving ? null : () => Navigator.pop(dialogContext),
//                 child: const Text('Cancel'),
//               ),
//               FilledButton(
//                 onPressed: isSaving
//                     ? null
//                     : () async {
//                         final value = controller.text.trim();
//                         if (value.isEmpty) {
//                           _showErrorSnackBar(
//                             context,
//                             'Please enter a valid name.',
//                           );
//                           return;
//                         }

//                         try {
//                           setState(() => isSaving = true);
//                           await onSubmit(value);
//                           if (dialogContext.mounted) {
//                             Navigator.pop(dialogContext);
//                           }
//                         } catch (_) {
//                           _showErrorSnackBar(
//                             context,
//                             'Could not save. The name may already exist.',
//                           );
//                         } finally {
//                           if (context.mounted) {
//                             setState(() => isSaving = false);
//                           }
//                         }
//                       },
//                 child: Text(isSaving ? 'Saving...' : 'Save'),
//               ),
//             ],
//           );
//         },
//       );
//     },
//   );
// }

// Future<void> _showPricedItemDialog({
//   required BuildContext context,
//   required String title,
//   required List<ProductType> productTypes,
//   required Future<void> Function({
//     required String name,
//     required double price,
//     String? productTypeId,
//   }) onSubmit,
// }) async {
//   final nameController = TextEditingController();
//   final priceController = TextEditingController();

//   await showDialog<void>(
//     context: context,
//     builder: (dialogContext) {
//       String? selectedProductTypeId;
//       bool isSaving = false;

//       return StatefulBuilder(
//         builder: (context, setState) {
//           return AlertDialog(
//             backgroundColor: AppColors.surface,
//             title: Text(title),
//             content: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   AppTextField(
//                     controller: nameController,
//                     label: 'Name',
//                     hintText: 'Enter name',
//                   ),
//                   const SizedBox(height: AppSpacing.md),
//                   AppTextField(
//                     controller: priceController,
//                     label: 'Price',
//                     hintText: 'Enter price',
//                     prefixIcon: Icons.attach_money,
//                   ),
//                   const SizedBox(height: AppSpacing.md),
//                   DropdownButtonFormField<String?>(
//                     value: selectedProductTypeId,
//                     dropdownColor: AppColors.surfaceAlt,
//                     decoration: const InputDecoration(
//                       labelText: 'Product type scope',
//                     ),
//                     items: [
//                       const DropdownMenuItem<String?>(
//                         value: null,
//                         child: Text('All product types'),
//                       ),
//                       ...productTypes.map(
//                         (item) => DropdownMenuItem<String?>(
//                           value: item.id,
//                           child: Text(item.name),
//                         ),
//                       ),
//                     ],
//                     onChanged: (value) {
//                       setState(() => selectedProductTypeId = value);
//                     },
//                   ),
//                 ],
//               ),
//             ),
//             actions: [
//               TextButton(
//                 onPressed: isSaving ? null : () => Navigator.pop(dialogContext),
//                 child: const Text('Cancel'),
//               ),
//               FilledButton(
//                 onPressed: isSaving
//                     ? null
//                     : () async {
//                         final name = nameController.text.trim();
//                         final price = double.tryParse(priceController.text.trim());

//                         if (name.isEmpty || price == null) {
//                           _showErrorSnackBar(
//                             context,
//                             'Enter valid name and price.',
//                           );
//                           return;
//                         }

//                         try {
//                           setState(() => isSaving = true);
//                           await onSubmit(
//                             name: name,
//                             price: price,
//                             productTypeId: selectedProductTypeId,
//                           );
//                           if (dialogContext.mounted) {
//                             Navigator.pop(dialogContext);
//                           }
//                         } catch (_) {
//                           _showErrorSnackBar(
//                             context,
//                             'Could not save this item.',
//                           );
//                         } finally {
//                           if (context.mounted) {
//                             setState(() => isSaving = false);
//                           }
//                         }
//                       },
//                 child: Text(isSaving ? 'Saving...' : 'Save'),
//               ),
//             ],
//           );
//         },
//       );
//     },
//   );
// }

// Future<void> _showBasePriceDialog({
//   required BuildContext context,
//   required WidgetRef ref,
// }) async {
//   final productTypes = ref.read(pricingSetupProductTypesProvider).asData?.value;
//   final sizes = ref.read(pricingSetupSizesProvider).asData?.value;
//   final threadTypes = ref.read(pricingSetupThreadTypesProvider).asData?.value;

//   if (productTypes == null ||
//       productTypes.isEmpty ||
//       sizes == null ||
//       sizes.isEmpty ||
//       threadTypes == null ||
//       threadTypes.isEmpty) {
//     _showErrorSnackBar(
//       context,
//       'Add product types, sizes, and thread types first.',
//     );
//     return;
//   }

//   final costController = TextEditingController();

//   await showDialog<void>(
//     context: context,
//     builder: (dialogContext) {
//       String? selectedProductTypeId = productTypes.first.id;
//       String? selectedSizeId = sizes.first.id;
//       String? selectedThreadTypeId = threadTypes.first.id;
//       bool isSaving = false;

//       return StatefulBuilder(
//         builder: (context, setState) {
//           return AlertDialog(
//             backgroundColor: AppColors.surface,
//             title: const Text('Add / Update Base Price'),
//             content: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   DropdownButtonFormField<String>(
//                     value: selectedProductTypeId,
//                     dropdownColor: AppColors.surfaceAlt,
//                     decoration: const InputDecoration(
//                       labelText: 'Product type',
//                     ),
//                     items: productTypes
//                         .map(
//                           (item) => DropdownMenuItem<String>(
//                             value: item.id,
//                             child: Text(item.name),
//                           ),
//                         )
//                         .toList(),
//                     onChanged: (value) {
//                       setState(() => selectedProductTypeId = value);
//                     },
//                   ),
//                   const SizedBox(height: AppSpacing.md),
//                   DropdownButtonFormField<String>(
//                     value: selectedSizeId,
//                     dropdownColor: AppColors.surfaceAlt,
//                     decoration: const InputDecoration(
//                       labelText: 'Size',
//                     ),
//                     items: sizes
//                         .map(
//                           (item) => DropdownMenuItem<String>(
//                             value: item.id,
//                             child: Text(item.name),
//                           ),
//                         )
//                         .toList(),
//                     onChanged: (value) {
//                       setState(() => selectedSizeId = value);
//                     },
//                   ),
//                   const SizedBox(height: AppSpacing.md),
//                   DropdownButtonFormField<String>(
//                     value: selectedThreadTypeId,
//                     dropdownColor: AppColors.surfaceAlt,
//                     decoration: const InputDecoration(
//                       labelText: 'Thread type',
//                     ),
//                     items: threadTypes
//                         .map(
//                           (item) => DropdownMenuItem<String>(
//                             value: item.id,
//                             child: Text(item.name),
//                           ),
//                         )
//                         .toList(),
//                     onChanged: (value) {
//                       setState(() => selectedThreadTypeId = value);
//                     },
//                   ),
//                   const SizedBox(height: AppSpacing.md),
//                   AppTextField(
//                     controller: costController,
//                     label: 'Base cost',
//                     hintText: 'Enter base cost',
//                     prefixIcon: Icons.attach_money,
//                   ),
//                 ],
//               ),
//             ),
//             actions: [
//               TextButton(
//                 onPressed: isSaving ? null : () => Navigator.pop(dialogContext),
//                 child: const Text('Cancel'),
//               ),
//               FilledButton(
//                 onPressed: isSaving
//                     ? null
//                     : () async {
//                         final baseCost =
//                             double.tryParse(costController.text.trim());

//                         if (selectedProductTypeId == null ||
//                             selectedSizeId == null ||
//                             selectedThreadTypeId == null ||
//                             baseCost == null) {
//                           _showErrorSnackBar(
//                             context,
//                             'Please complete all fields correctly.',
//                           );
//                           return;
//                         }

//                         try {
//                           setState(() => isSaving = true);
//                           await ref
//                               .read(pricingSetupRepositoryProvider)
//                               .saveBasePrice(
//                                 productTypeId: selectedProductTypeId!,
//                                 sizeId: selectedSizeId!,
//                                 threadTypeId: selectedThreadTypeId!,
//                                 baseCost: baseCost,
//                               );

//                           if (dialogContext.mounted) {
//                             Navigator.pop(dialogContext);
//                           }
//                         } catch (_) {
//                           _showErrorSnackBar(
//                             context,
//                             'Could not save base price.',
//                           );
//                         } finally {
//                           if (context.mounted) {
//                             setState(() => isSaving = false);
//                           }
//                         }
//                       },
//                 child: Text(isSaving ? 'Saving...' : 'Save'),
//               ),
//             ],
//           );
//         },
//       );
//     },
//   );
// }

// void _showErrorSnackBar(BuildContext context, String message) {
//   ScaffoldMessenger.of(context).showSnackBar(
//     SnackBar(
//       content: Text(message),
//       backgroundColor: AppColors.danger,
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/core/database/app_database.dart'
    hide Material;
import 'package:handmade_business_app/features/pricing_setup/models/base_price_view_model.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../pricing_setup/providers/pricing_setup_providers.dart';
import '../../pricing_setup/providers/pricing_setup_repository_provider.dart';
import '../widgets/setup_section_header.dart';

import 'package:handmade_business_app/features/pricing_setup/models/priced_item_input.dart';

class PricingSetupScreen extends ConsumerWidget {
  const PricingSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 6,
      child: AppScaffold(
        title: 'Pricing Setup',
        bodyPadding: EdgeInsets.zero,
        body: Column(
          children: [
            Material(
              color: AppColors.background,
              child: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: AppColors.divider,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textSecondary,
                indicatorColor: AppColors.primary,
                tabs: const [
                  Tab(text: 'Product Types'),
                  Tab(text: 'Sizes'),
                  Tab(text: 'Thread Types'),
                  Tab(text: 'Base Prices'),
                  Tab(text: 'Accessories'),
                  Tab(text: 'Additions'),
                ],
              ),
            ),
            const Expanded(
              child: TabBarView(
                children: [
                  _ProductTypesTab(),
                  _SizesTab(),
                  _ThreadTypesTab(),
                  _BasePricesTab(),
                  _AccessoriesTab(),
                  _AdditionsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductTypesTab extends ConsumerWidget {
  const _ProductTypesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(pricingSetupProductTypesProvider);

    return _NamedItemsBody(
      title: 'Product Types',
      subtitle: 'Define product categories like bag, curtain, accessory.',
      actionLabel: 'Add',
      asyncItems: items,
      itemTitle: (item) => item.name,
      onAddPressed: () => _showSimpleNameDialog(
        context: context,
        title: 'Add Product Type',
        fieldLabel: 'Product type name',
        onSubmit: (value) async {
          await ref
              .read(pricingSetupRepositoryProvider)
              .addProductType(value.trim());
        },
      ),
      onEditPressed: (item) => _showSimpleNameDialog(
        context: context,
        title: 'Edit Product Type',
        fieldLabel: 'Product type name',
        initialValue: item.name,
        onSubmit: (value) async {
          await ref.read(pricingSetupRepositoryProvider).updateProductType(
                id: item.id,
                name: value.trim(),
              );
        },
      ),
      onDeletePressed: (item) => _confirmDeleteAndRun(
        context: context,
        title: 'Delete Product Type',
        message: 'Delete "${item.name}"?',
        onDelete: () async {
          await ref
              .read(pricingSetupRepositoryProvider)
              .deleteProductType(item.id);
        },
      ),
    );
  }
}

class _SizesTab extends ConsumerWidget {
  const _SizesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(pricingSetupSizesProvider);

    return _NamedItemsBody(
      title: 'Sizes',
      subtitle: 'Add sizes used by your pricing combinations.',
      actionLabel: 'Add',
      asyncItems: items,
      itemTitle: (item) => item.name,
      onAddPressed: () => _showSimpleNameDialog(
        context: context,
        title: 'Add Size',
        fieldLabel: 'Size name',
        onSubmit: (value) async {
          await ref.read(pricingSetupRepositoryProvider).addSize(value.trim());
        },
      ),
      onEditPressed: (item) => _showSimpleNameDialog(
        context: context,
        title: 'Edit Size',
        fieldLabel: 'Size name',
        initialValue: item.name,
        onSubmit: (value) async {
          await ref.read(pricingSetupRepositoryProvider).updateSize(
                id: item.id,
                name: value.trim(),
              );
        },
      ),
      onDeletePressed: (item) => _confirmDeleteAndRun(
        context: context,
        title: 'Delete Size',
        message: 'Delete "${item.name}"?',
        onDelete: () async {
          await ref.read(pricingSetupRepositoryProvider).deleteSize(item.id);
        },
      ),
    );
  }
}

class _ThreadTypesTab extends ConsumerWidget {
  const _ThreadTypesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(pricingSetupThreadTypesProvider);

    return _NamedItemsBody(
      title: 'Thread Types',
      subtitle: 'Add thread/material types used in pricing.',
      actionLabel: 'Add',
      asyncItems: items,
      itemTitle: (item) => item.name,
      onAddPressed: () => _showSimpleNameDialog(
        context: context,
        title: 'Add Thread Type',
        fieldLabel: 'Thread type name',
        onSubmit: (value) async {
          await ref
              .read(pricingSetupRepositoryProvider)
              .addThreadType(value.trim());
        },
      ),
      onEditPressed: (item) => _showSimpleNameDialog(
        context: context,
        title: 'Edit Thread Type',
        fieldLabel: 'Thread type name',
        initialValue: item.name,
        onSubmit: (value) async {
          await ref.read(pricingSetupRepositoryProvider).updateThreadType(
                id: item.id,
                name: value.trim(),
              );
        },
      ),
      onDeletePressed: (item) => _confirmDeleteAndRun(
        context: context,
        title: 'Delete Thread Type',
        message: 'Delete "${item.name}"?',
        onDelete: () async {
          await ref
              .read(pricingSetupRepositoryProvider)
              .deleteThreadType(item.id);
        },
      ),
    );
  }
}

class _BasePricesTab extends ConsumerWidget {
  const _BasePricesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final basePrices = ref.watch(pricingSetupBasePricesProvider);
    final productTypes = ref.watch(pricingSetupProductTypesProvider);
    final sizes = ref.watch(pricingSetupSizesProvider);
    final threadTypes = ref.watch(pricingSetupThreadTypesProvider);

    final canOpenDialog = productTypes.asData?.value.isNotEmpty == true &&
        sizes.asData?.value.isNotEmpty == true &&
        threadTypes.asData?.value.isNotEmpty == true;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SetupSectionHeader(
                title: 'Base Prices',
                subtitle:
                    'The core rule: (product type + size + thread type) → base cost.',
                actionLabel: 'Add',
                onPressed: () async {
                  if (!canOpenDialog) {
                    _showErrorSnackBar(
                      context,
                      'Add product types, sizes, and thread types first.',
                    );
                    return;
                  }

                  await _showBasePriceDialog(
                    context: context,
                    ref: ref,
                  );
                },
              ),
              const SizedBox(height: AppSpacing.md),
              const Text(
                'This screen defines the foundation of pricing. The same size can have different base costs depending on thread type.',
                style: AppTextStyles.subtitle,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        basePrices.when(
          data: (items) {
            if (items.isEmpty) {
              return const _EmptySetupState(
                message: 'No base prices yet. Add your first combination.',
              );
            }

            return Column(
              children: items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: _BasePriceCard(
                        item: item,
                        onEditPressed: () async {
                          await _showBasePriceDialog(
                            context: context,
                            ref: ref,
                            editingItem: item,
                          );
                        },
                        onDeletePressed: () => _confirmDeleteAndRun(
                          context: context,
                          title: 'Delete Base Price',
                          message:
                              'Delete ${item.productTypeName} / ${item.sizeName} / ${item.threadTypeName}?',
                          onDelete: () async {
                            await ref
                                .read(pricingSetupRepositoryProvider)
                                .deleteBasePrice(item.id);
                          },
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
          loading: () => const _LoadingCard(),
          error: (error, stackTrace) => _ErrorCard(error: error.toString()),
        ),
      ],
    );
  }
}

class _AccessoriesTab extends ConsumerWidget {
  const _AccessoriesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accessories = ref.watch(pricingSetupAccessoriesProvider);
    final productTypes = ref.watch(pricingSetupProductTypesProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        AppCard(
          child: SetupSectionHeader(
            title: 'Accessories',
            subtitle:
                'Add optional paid accessories like chain, zipper, strap.',
            actionLabel: 'Add',
            onPressed: () async {
              final productTypeRows = productTypes.asData?.value ?? [];
              await _showPricedItemDialog(
                context: context,
                title: 'Add Accessory',
                productTypes: productTypeRows,
                onSubmit: (input) async {
                  await ref.read(pricingSetupRepositoryProvider).addAccessory(
                        name: input.name,
                        price: input.price,
                        productTypeId: input.productTypeId,
                      );
                },
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        accessories.when(
          data: (items) {
            if (items.isEmpty) {
              return const _EmptySetupState(
                message: 'No accessories yet.',
              );
            }

            return Column(
              children: items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: AppCard(
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name, style: AppTextStyles.title),
                                  const SizedBox(height: AppSpacing.xxs),
                                  Text(
                                    item.productTypeId == null
                                        ? 'All product types'
                                        : 'Linked to a specific product type',
                                    style: AppTextStyles.subtitle,
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '\$${item.price.toStringAsFixed(0)}',
                              style: AppTextStyles.headline
                                  .copyWith(color: AppColors.primary),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            _ItemActionsButton(
                              onEditPressed: () async {
                                final productTypeRows =
                                    productTypes.asData?.value ?? [];
                                await _showPricedItemDialog(
                                  context: context,
                                  title: 'Edit Accessory',
                                  productTypes: productTypeRows,
                                  initialInput: PricedItemInput(
                                    name: item.name,
                                    price: item.price,
                                    productTypeId: item.productTypeId,
                                  ),
                                  onSubmit: (input) async {
                                    await ref
                                        .read(pricingSetupRepositoryProvider)
                                        .updateAccessory(
                                          id: item.id,
                                          input: input,
                                        );
                                  },
                                );
                              },
                              onDeletePressed: () => _confirmDeleteAndRun(
                                context: context,
                                title: 'Delete Accessory',
                                message: 'Delete "${item.name}"?',
                                onDelete: () async {
                                  await ref
                                      .read(pricingSetupRepositoryProvider)
                                      .deleteAccessory(item.id);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
          loading: () => const _LoadingCard(),
          error: (error, stackTrace) => _ErrorCard(error: error.toString()),
        ),
      ],
    );
  }
}

class _AdditionsTab extends ConsumerWidget {
  const _AdditionsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final additions = ref.watch(pricingSetupAdditionsProvider);
    final productTypes = ref.watch(pricingSetupProductTypesProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        AppCard(
          child: SetupSectionHeader(
            title: 'Handmade Additions',
            subtitle:
                'Add handmade paid extras like beads, embroidery, fringe.',
            actionLabel: 'Add',
            onPressed: () async {
              final productTypeRows = productTypes.asData?.value ?? [];
              await _showPricedItemDialog(
                context: context,
                title: 'Add Addition',
                productTypes: productTypeRows,
                onSubmit: (input) async {
                  await ref.read(pricingSetupRepositoryProvider).addAddition(
                        name: input.name,
                        price: input.price,
                        productTypeId: input.productTypeId,
                      );
                },
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        additions.when(
          data: (items) {
            if (items.isEmpty) {
              return const _EmptySetupState(
                message: 'No additions yet.',
              );
            }

            return Column(
              children: items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: AppCard(
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name, style: AppTextStyles.title),
                                  const SizedBox(height: AppSpacing.xxs),
                                  Text(
                                    item.productTypeId == null
                                        ? 'All product types'
                                        : 'Linked to a specific product type',
                                    style: AppTextStyles.subtitle,
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '\$${item.price.toStringAsFixed(0)}',
                              style: AppTextStyles.headline
                                  .copyWith(color: AppColors.primary),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            _ItemActionsButton(
                              onEditPressed: () async {
                                final productTypeRows =
                                    productTypes.asData?.value ?? [];
                                await _showPricedItemDialog(
                                  context: context,
                                  title: 'Edit Addition',
                                  productTypes: productTypeRows,
                                  initialInput: PricedItemInput(
                                    name: item.name,
                                    price: item.price,
                                    productTypeId: item.productTypeId,
                                  ),
                                  onSubmit: (input) async {
                                    await ref
                                        .read(pricingSetupRepositoryProvider)
                                        .updateAddition(
                                          id: item.id,
                                          input: input,
                                        );
                                  },
                                );
                              },
                              onDeletePressed: () => _confirmDeleteAndRun(
                                context: context,
                                title: 'Delete Addition',
                                message: 'Delete "${item.name}"?',
                                onDelete: () async {
                                  await ref
                                      .read(pricingSetupRepositoryProvider)
                                      .deleteAddition(item.id);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
          loading: () => const _LoadingCard(),
          error: (error, stackTrace) => _ErrorCard(error: error.toString()),
        ),
      ],
    );
  }
}

class _NamedItemsBody<T> extends StatelessWidget {
  const _NamedItemsBody({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.asyncItems,
    required this.itemTitle,
    required this.onAddPressed,
    required this.onEditPressed,
    required this.onDeletePressed,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final AsyncValue<List<T>> asyncItems;
  final String Function(T item) itemTitle;
  final VoidCallback onAddPressed;
  final Future<void> Function(T item) onEditPressed;
  final Future<void> Function(T item) onDeletePressed;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        AppCard(
          child: SetupSectionHeader(
            title: title,
            subtitle: subtitle,
            actionLabel: actionLabel,
            onPressed: onAddPressed,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        asyncItems.when(
          data: (items) {
            if (items.isEmpty) {
              return const _EmptySetupState(
                message: 'No items yet.',
              );
            }

            return Column(
              children: items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: AppCard(
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                itemTitle(item),
                                style: AppTextStyles.title,
                              ),
                            ),
                            _ItemActionsButton(
                              onEditPressed: () => onEditPressed(item),
                              onDeletePressed: () => onDeletePressed(item),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
          loading: () => const _LoadingCard(),
          error: (error, stackTrace) => _ErrorCard(error: error.toString()),
        ),
      ],
    );
  }
}

class _BasePriceCard extends StatelessWidget {
  const _BasePriceCard({
    required this.item,
    required this.onEditPressed,
    required this.onDeletePressed,
  });

  final BasePriceView item;
  final VoidCallback onEditPressed;
  final VoidCallback onDeletePressed;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.productTypeName,
                  style: AppTextStyles.title,
                ),
              ),
              _ItemActionsButton(
                onEditPressed: onEditPressed,
                onDeletePressed: onDeletePressed,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              _MetaChip(label: item.sizeName),
              _MetaChip(label: item.threadTypeName),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Text('Base Cost', style: AppTextStyles.subtitle),
              const Spacer(),
              Text(
                '\$${item.baseCost.toStringAsFixed(0)}',
                style:
                    AppTextStyles.headline.copyWith(color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ItemActionsButton extends StatelessWidget {
  const _ItemActionsButton({
    required this.onEditPressed,
    required this.onDeletePressed,
  });

  final VoidCallback onEditPressed;
  final VoidCallback onDeletePressed;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      color: AppColors.surfaceAlt,
      onSelected: (value) {
        if (value == 'edit') {
          onEditPressed();
          return;
        }
        if (value == 'delete') {
          onDeletePressed();
        }
      },
      itemBuilder: (context) => const [
        PopupMenuItem<String>(
          value: 'edit',
          child: Text('Edit'),
        ),
        PopupMenuItem<String>(
          value: 'delete',
          child: Text('Delete'),
        ),
      ],
      child: const Padding(
        padding: EdgeInsets.all(4),
        child: Icon(
          Icons.more_vert,
          color: AppColors.textSecondary,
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
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(label, style: AppTextStyles.label),
    );
  }
}

class _EmptySetupState extends StatelessWidget {
  const _EmptySetupState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Text(message, style: AppTextStyles.subtitle),
      ),
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return const AppCard(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.error});

  final String error;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Text(
        error,
        style: AppTextStyles.body.copyWith(color: AppColors.danger),
      ),
    );
  }
}

Future<void> _showSimpleNameDialog({
  required BuildContext context,
  required String title,
  required String fieldLabel,
  String? initialValue,
  required Future<void> Function(String value) onSubmit,
}) async {
  final controller = TextEditingController(text: initialValue ?? '');

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      bool isSaving = false;

      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: AppColors.surface,
            title: Text(title),
            content: AppTextField(
              controller: controller,
              label: fieldLabel,
              hintText: 'Enter name',
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        final value = controller.text.trim();
                        if (value.isEmpty) {
                          _showErrorSnackBar(
                            context,
                            'Please enter a valid name.',
                          );
                          return;
                        }

                        try {
                          setState(() => isSaving = true);
                          await onSubmit(value);
                          if (dialogContext.mounted) {
                            Navigator.pop(dialogContext);
                          }
                        } catch (_) {
                          _showErrorSnackBar(
                            context,
                            'Could not save. The name may already exist or be used elsewhere.',
                          );
                        } finally {
                          if (context.mounted) {
                            setState(() => isSaving = false);
                          }
                        }
                      },
                child: Text(isSaving ? 'Saving...' : 'Save'),
              ),
            ],
          );
        },
      );
    },
  );
}

Future<void> _showPricedItemDialog({
  required BuildContext context,
  required String title,
  required List<ProductType> productTypes,
  PricedItemInput? initialInput,
  required Future<void> Function(PricedItemInput input) onSubmit,
}) async {
  final nameController = TextEditingController(text: initialInput?.name ?? '');
  final priceController = TextEditingController(
    text: initialInput == null ? '' : initialInput.price.toStringAsFixed(0),
  );

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      String? selectedProductTypeId = initialInput?.productTypeId;
      bool isSaving = false;

      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: AppColors.surface,
            title: Text(title),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppTextField(
                    controller: nameController,
                    label: 'Name',
                    hintText: 'Enter name',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    controller: priceController,
                    label: 'Price',
                    hintText: 'Enter price',
                    prefixIcon: Icons.attach_money,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String?>(
                    value: selectedProductTypeId,
                    dropdownColor: AppColors.surfaceAlt,
                    decoration: const InputDecoration(
                      labelText: 'Product type scope',
                    ),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('All product types'),
                      ),
                      ...productTypes.map(
                        (item) => DropdownMenuItem<String?>(
                          value: item.id,
                          child: Text(item.name),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => selectedProductTypeId = value);
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        final name = nameController.text.trim();
                        final price =
                            double.tryParse(priceController.text.trim());

                        if (name.isEmpty || price == null) {
                          _showErrorSnackBar(
                            context,
                            'Enter valid name and price.',
                          );
                          return;
                        }

                        try {
                          setState(() => isSaving = true);
                          await onSubmit(
                            PricedItemInput(
                              name: name,
                              price: price,
                              productTypeId: selectedProductTypeId,
                            ),
                          );
                          if (dialogContext.mounted) {
                            Navigator.pop(dialogContext);
                          }
                        } catch (_) {
                          _showErrorSnackBar(
                            context,
                            'Could not save this item.',
                          );
                        } finally {
                          if (context.mounted) {
                            setState(() => isSaving = false);
                          }
                        }
                      },
                child: Text(isSaving ? 'Saving...' : 'Save'),
              ),
            ],
          );
        },
      );
    },
  );
}

Future<void> _showBasePriceDialog({
  required BuildContext context,
  required WidgetRef ref,
  BasePriceView? editingItem,
}) async {
  final productTypes = ref.read(pricingSetupProductTypesProvider).asData?.value;
  final sizes = ref.read(pricingSetupSizesProvider).asData?.value;
  final threadTypes = ref.read(pricingSetupThreadTypesProvider).asData?.value;

  if (productTypes == null ||
      productTypes.isEmpty ||
      sizes == null ||
      sizes.isEmpty ||
      threadTypes == null ||
      threadTypes.isEmpty) {
    _showErrorSnackBar(
      context,
      'Add product types, sizes, and thread types first.',
    );
    return;
  }

  final costController = TextEditingController(
    text: editingItem == null ? '' : editingItem.baseCost.toStringAsFixed(0),
  );

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      String? selectedProductTypeId =
          editingItem?.productTypeId ?? productTypes.first.id;
      String? selectedSizeId = editingItem?.sizeId ?? sizes.first.id;
      String? selectedThreadTypeId =
          editingItem?.threadTypeId ?? threadTypes.first.id;
      bool isSaving = false;

      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: AppColors.surface,
            title: Text(
              editingItem == null
                  ? 'Add / Update Base Price'
                  : 'Edit Base Price',
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    value: selectedProductTypeId,
                    dropdownColor: AppColors.surfaceAlt,
                    decoration: const InputDecoration(
                      labelText: 'Product type',
                    ),
                    items: productTypes
                        .map(
                          (item) => DropdownMenuItem<String>(
                            value: item.id,
                            child: Text(item.name),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() => selectedProductTypeId = value);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    value: selectedSizeId,
                    dropdownColor: AppColors.surfaceAlt,
                    decoration: const InputDecoration(
                      labelText: 'Size',
                    ),
                    items: sizes
                        .map(
                          (item) => DropdownMenuItem<String>(
                            value: item.id,
                            child: Text(item.name),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() => selectedSizeId = value);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    value: selectedThreadTypeId,
                    dropdownColor: AppColors.surfaceAlt,
                    decoration: const InputDecoration(
                      labelText: 'Thread type',
                    ),
                    items: threadTypes
                        .map(
                          (item) => DropdownMenuItem<String>(
                            value: item.id,
                            child: Text(item.name),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() => selectedThreadTypeId = value);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    controller: costController,
                    label: 'Base cost',
                    hintText: 'Enter base cost',
                    prefixIcon: Icons.attach_money,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        final baseCost =
                            double.tryParse(costController.text.trim());

                        if (selectedProductTypeId == null ||
                            selectedSizeId == null ||
                            selectedThreadTypeId == null ||
                            baseCost == null) {
                          _showErrorSnackBar(
                            context,
                            'Please complete all fields correctly.',
                          );
                          return;
                        }

                        try {
                          setState(() => isSaving = true);
                          await ref
                              .read(pricingSetupRepositoryProvider)
                              .saveBasePrice(
                                id: editingItem?.id,
                                productTypeId: selectedProductTypeId!,
                                sizeId: selectedSizeId!,
                                threadTypeId: selectedThreadTypeId!,
                                baseCost: baseCost,
                              );

                          if (dialogContext.mounted) {
                            Navigator.pop(dialogContext);
                          }
                        } catch (_) {
                          _showErrorSnackBar(
                            context,
                            'Could not save base price.',
                          );
                        } finally {
                          if (context.mounted) {
                            setState(() => isSaving = false);
                          }
                        }
                      },
                child: Text(isSaving ? 'Saving...' : 'Save'),
              ),
            ],
          );
        },
      );
    },
  );
}

Future<void> _confirmDeleteAndRun({
  required BuildContext context,
  required String title,
  required String message,
  required Future<void> Function() onDelete,
}) async {
  final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
          bool isDeleting = false;

          return StatefulBuilder(
            builder: (context, setState) {
              return AlertDialog(
                backgroundColor: AppColors.surface,
                title: Text(title),
                content: Text(message, style: AppTextStyles.body),
                actions: [
                  TextButton(
                    onPressed: isDeleting
                        ? null
                        : () => Navigator.pop(dialogContext, false),
                    child: const Text('Cancel'),
                  ),
                  FilledButton(
                    onPressed: isDeleting
                        ? null
                        : () async {
                            try {
                              setState(() => isDeleting = true);
                              await onDelete();
                              if (dialogContext.mounted) {
                                Navigator.pop(dialogContext, true);
                              }
                            } catch (_) {
                              _showErrorSnackBar(
                                context,
                                'Could not delete this item because it may be used elsewhere.',
                              );
                              if (dialogContext.mounted) {
                                Navigator.pop(dialogContext, false);
                              }
                            }
                          },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.danger,
                    ),
                    child: Text(isDeleting ? 'Deleting...' : 'Delete'),
                  ),
                ],
              );
            },
          );
        },
      ) ??
      false;

  if (!confirmed || !context.mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Deleted successfully'),
    ),
  );
}

void _showErrorSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: AppColors.danger,
    ),
  );
}
